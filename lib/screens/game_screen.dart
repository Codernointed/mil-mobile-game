import 'package:flutter/material.dart';
import 'package:truthforge/services/game_service.dart';
import 'package:truthforge/models/mission.dart';
import 'package:truthforge/models/character.dart';
import 'package:truthforge/widgets/trust_bar_widget.dart';
import 'package:truthforge/widgets/character_avatar_widget.dart';
import 'package:truthforge/widgets/choice_button_widget.dart';
import 'dart:async';
import 'dart:math';
import 'dart:ui';

/// Floating message for visual feedback
class FloatingMessage {
  final String text;
  final Color color;
  final double scale;
  final int id;

  const FloatingMessage({
    required this.text,
    required this.color,
    required this.scale,
    required this.id,
  });
}

/// Main game screen for TruthForge gameplay
class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with TickerProviderStateMixin {
  final GameService _gameService = GameService.instance;

  late AnimationController _sceneController;
  late AnimationController _characterController;
  late AnimationController _backgroundController;
  late AnimationController _particleController;
  late AnimationController _trustPulseController;
  late AnimationController _continuePulseController;

  late Animation<double> _sceneOpacity;
  late Animation<double> _characterBounce;
  late Animation<double> _backgroundScale;
  late Animation<double> _particleScale;
  late Animation<double> _trustGlow;
  late Animation<double> _continueGlow;

  String _characterEmotion = 'neutral';
  List<FloatingMessage> _floatingMessages = [];
  Timer? _messageTimer;
  bool _isTransitioning = false;
  bool _isContinuePressed = false;

  @override
  void initState() {
    super.initState();

    // Initialize game service first
    _initializeGameService();

    _sceneController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _characterController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    _backgroundController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _particleController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _trustPulseController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _continuePulseController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat(reverse: true); // Gentle pulsing animation

    _sceneOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _sceneController, curve: Curves.easeInOut),
    );

    _characterBounce = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _characterController, curve: Curves.elasticOut),
    );

    _backgroundScale = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _backgroundController, curve: Curves.easeInOut),
    );

    _particleScale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _particleController, curve: Curves.easeOut),
    );

    _trustGlow = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _trustPulseController, curve: Curves.easeInOut),
    );

    _continueGlow = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(
          parent: _continuePulseController, curve: Curves.easeInOut),
    );

    _sceneController.forward();
  }

  Future<void> _initializeGameService() async {
    await _gameService.initialize();

    // Set initial scene if not set
    if (_gameService.currentScene == null) {
      // Start with the first mission
      final firstMissionId = 'M00'; // Tutorial mission
      _gameService.startMission(firstMissionId);

      // Force a rebuild to show the content
      if (mounted) {
        setState(() {});
      }
    }
  }

  @override
  void dispose() {
    _sceneController.dispose();
    _characterController.dispose();
    _backgroundController.dispose();
    _particleController.dispose();
    _trustPulseController.dispose();
    _continuePulseController.dispose();
    _messageTimer?.cancel();
    super.dispose();
  }

  void _onChoiceSelected(Choice choice) async {
    print('🎮 Choice selected: ${choice.id} - ${choice.text}');
    if (_isTransitioning) {
      print('⚠️ Already transitioning, ignoring choice');
      return;
    }
    _isTransitioning = true;

    // Show immediate visual feedback
    print('🎮 Starting choice selection: ${choice.id}');
    await _showChoiceFeedback(choice);

    // Show consequences in popup dialog and handle all transitions automatically
    await _showConsequencesDialog(choice);

    // Apply stat changes with visual effects after transition
    await _animateStatChanges(choice.statChanges);

    // Force UI refresh to show new scene
    if (mounted) {
      setState(() {});
      print(
          '🔄 UI refreshed after choice. Current scene: ${_gameService.currentScene?.id}');
      print('📝 Scene text: ${_gameService.currentScene?.narratorText}');
      print('🎯 Has choices: ${_gameService.currentScene?.hasChoices}');
    }

    _isTransitioning = false;
  }

  Future<void> _showChoiceFeedback(Choice choice) async {
    // Simple visual feedback - no messages yet
    _characterEmotion = choice.isCorrectChoice ? 'joyful' : 'neutral';

    // Animate character reaction
    _characterController.reset();
    _characterController.forward();

    await Future.delayed(const Duration(milliseconds: 600));
  }

  Future<void> _showConsequencesDialog(Choice choice) async {
    // Get the consequences from the choice stat changes
    final trustChange = choice.statChanges.communityTrust;
    final milChange = choice.statChanges.milScore;
    final integrityChange = choice.statChanges.personalIntegrity;

    // Show popup dialog with consequences
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Row(
            children: [
              Icon(
                choice.isCorrectChoice ? Icons.check_circle : Icons.warning,
                color: choice.isCorrectChoice ? Colors.green : Colors.orange,
              ),
              const SizedBox(width: 10),
              Text(
                choice.isCorrectChoice ? 'Good Decision!' : 'Consequences',
                style: TextStyle(
                  color: choice.isCorrectChoice ? Colors.green : Colors.orange,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Your choice has had these effects:',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              if (trustChange != 0) ...[
                Row(
                  children: [
                    Icon(
                      trustChange > 0 ? Icons.trending_up : Icons.trending_down,
                      color: trustChange > 0 ? Colors.green : Colors.red,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Community Trust: ${trustChange > 0 ? '+' : ''}$trustChange',
                      style: TextStyle(
                        color: trustChange > 0 ? Colors.green : Colors.red,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],
              if (milChange != 0) ...[
                Row(
                  children: [
                    Icon(
                      Icons.school,
                      color: milChange > 0 ? Colors.blue : Colors.grey,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'MIL Score: ${milChange > 0 ? '+' : ''}$milChange',
                      style: TextStyle(
                        color: milChange > 0 ? Colors.blue : Colors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],
              if (integrityChange != 0) ...[
                Row(
                  children: [
                    Icon(
                      Icons.person,
                      color: integrityChange > 0 ? Colors.purple : Colors.red,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Personal Integrity: ${integrityChange > 0 ? '+' : ''}$integrityChange',
                      style: TextStyle(
                        color: integrityChange > 0 ? Colors.purple : Colors.red,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 16),
              Text(
                choice.isCorrectChoice
                    ? 'This choice strengthens your MIL skills!'
                    : 'This choice teaches you about the consequences of misinformation.',
                style: TextStyle(
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actions: [
            // Auto-close after 2 seconds - no manual button needed
            Builder(
              builder: (context) {
                Future.delayed(const Duration(seconds: 2), () {
                  if (Navigator.of(context).canPop()) {
                    Navigator.of(context).pop();
                  }
                });
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                            const Color(0xFF00FF88)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Continuing automatically...',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        );
      },
    );

    // Wait a moment after dialog closes
    await Future.delayed(const Duration(milliseconds: 500));

    print('🔄 Dialog closed, now making choice...');

    // Make the choice - this will automatically transition to the outcome scene
    _gameService.makeChoice(choice.id);

    // Get the new scene (should be the outcome scene now)
    final newScene = _gameService.currentScene;
    print('📄 Scene after choice: ${newScene?.id}');

    // Force UI update to show the outcome scene
    if (mounted) {
      setState(() {});
      print('✅ UI updated to show outcome scene');
    }
  }

  Future<void> _animateStatChanges(StatChanges changes) async {
    // Animate trust bar changes
    if (changes.communityTrust != 0) {
      final isPositive = changes.communityTrust > 0;
      _trustPulseController.reset();
      _trustPulseController.forward();

      _addFloatingMessage(
        '${isPositive ? '+' : ''}${changes.communityTrust} Trust',
        isPositive ? Colors.green : Colors.red,
        1.0,
      );
    }

    await Future.delayed(const Duration(milliseconds: 800));
  }

  Future<void> _showChoiceOutcome(Scene outcomeScene) async {
    print('🎭 Showing choice outcome: ${outcomeScene.id}');

    // Update character based on outcome
    if (outcomeScene.characterAssetIds.isNotEmpty) {
      final characterId = outcomeScene.characterAssetIds.first;
      if (characterId.contains('Worried') ||
          characterId.contains('Sad') ||
          characterId.contains('Distraught')) {
        _characterEmotion = 'worried';
      } else if (characterId.contains('Joyful') ||
          characterId.contains('Cheerful') ||
          characterId.contains('Happy')) {
        _characterEmotion = 'joyful';
      } else if (characterId.contains('Wise') ||
          characterId.contains('Confident')) {
        _characterEmotion = 'wise';
      } else {
        _characterEmotion = 'neutral';
      }
    }

    // Apply any stat changes from the outcome scene
    if (outcomeScene.statChanges != null) {
      print(
          '📊 Applying outcome stat changes: Trust ${outcomeScene.statChanges!.communityTrust}, Score ${outcomeScene.statChanges!.milScore}');
      await _animateStatChanges(outcomeScene.statChanges!);
    }

    // Show MIL lesson if available
    if (outcomeScene.milLesson != null && outcomeScene.milLesson!.isNotEmpty) {
      await Future.delayed(const Duration(milliseconds: 500));
      _addFloatingMessage('💡 ${outcomeScene.milLesson}', Colors.blue, 2.0);
      await Future.delayed(const Duration(seconds: 2));
    }

    // Handle artifact unlocks
    if (outcomeScene.artifactUnlocked != null) {
      await Future.delayed(const Duration(milliseconds: 300));
      _gameService.unlockArtifact(outcomeScene.artifactUnlocked!);
      _addFloatingMessage('🔓 New Artifact Unlocked!', Colors.purple, 1.5);
      await Future.delayed(const Duration(seconds: 1));
    }

    // Check if this is an ending scene
    if (outcomeScene.isEnding) {
      print('🎉 Outcome scene is ending, celebrating mission...');
      await _celebrateMissionEnd();
    }
    // Note: Auto-advance is now handled in _onChoiceSelected after this method completes
  }

  Future<void> _autoContinueStory() async {
    // Try to find the next logical scene in the current mission
    final currentMission = _gameService.currentMission;
    final currentScene = _gameService.currentScene;

    print('🔄 _autoContinueStory called');
    print('📍 Current mission: ${currentMission?.id}');
    print('📍 Current scene: ${currentScene?.id}');

    if (currentMission != null && currentScene != null) {
      // Try to advance to the next numbered scene
      final sceneParts = currentScene.id.split('_');
      if (sceneParts.length >= 2) {
        final sceneNumber = int.tryParse(sceneParts.last.replaceAll('S', ''));
        if (sceneNumber != null) {
          final nextSceneId = '${currentMission.id}_S${sceneNumber + 1}';
          print('🔄 Trying auto-advance to: $nextSceneId');

          // Check if this scene exists in the current mission
          final nextScene = currentMission.getScene(nextSceneId);
          if (nextScene != null) {
            print('✅ Found next scene: $nextSceneId');
            _gameService.gameState.currentSceneId = nextSceneId;
            if (mounted) {
              setState(() {});
              print('✅ Auto-advanced to: $nextSceneId');
              print('📝 Next scene text: ${nextScene.narratorText}');
              print('🎯 Next scene has choices: ${nextScene.hasChoices}');
            }
          } else {
            print('❌ Auto-advance failed, no scene: $nextSceneId');
            // Try with just the scene number
            final simpleNextSceneId = 'S${sceneNumber + 1}';
            final simpleNextScene = currentMission.getScene(simpleNextSceneId);
            if (simpleNextScene != null) {
              print('✅ Found scene with simple ID: $simpleNextSceneId');
              _gameService.gameState.currentSceneId = simpleNextSceneId;
              if (mounted) {
                setState(() {});
              }
            } else {
              print('❌ No fallback scene found either');
            }
          }
        } else {
          print('❌ Could not parse scene number from: ${sceneParts.last}');
        }
      } else {
        print('❌ Scene ID format unexpected: ${currentScene.id}');
      }
    } else {
      print('❌ Missing current mission or scene');
    }
  }

  Future<void> _celebrateMissionEnd() async {
    _characterEmotion = 'cheerful';
    _addFloatingMessage('Mission Complete! 🎉', Colors.green, 1.5);

    _characterController.reset();
    _characterController.forward();

    await Future.delayed(const Duration(seconds: 2));

    final mission = _gameService.currentMission;
    if (mission != null) {
      _gameService.completeCurrentMission();

      // Check for artifact unlock
      final scene = _gameService.currentScene;
      if (scene?.artifactUnlocked != null) {
        _gameService.unlockArtifact(scene!.artifactUnlocked!);
        _addFloatingMessage('New Artifact Unlocked! 🔧', Colors.purple, 1.3);
      }
    }

    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  Future<void> _continueStory() async {
    final currentScene = _gameService.currentScene;

    if (currentScene == null) {
      print('❌ No current scene to continue from');
      return;
    }

    print(
        '📄 Current scene: ${currentScene.id}, next: ${currentScene.nextSceneId}');

    // Add smooth transition animation
    await _sceneController.reverse();

    // If this scene has a next scene ID, move to it
    if (currentScene.nextSceneId != null) {
      print('🔄 Moving to next scene: ${currentScene.nextSceneId}');

      // Update the game state to the next scene
      _gameService.gameState.currentSceneId = currentScene.nextSceneId!;

      // Show transition message
      _addFloatingMessage('Continuing your journey...', Colors.blue, 0.8);

      // Wait a bit for visual feedback
      await Future.delayed(const Duration(milliseconds: 500));
    } else if (currentScene.isEnding) {
      print('🎉 Scene is ending, completing mission...');
      await _celebrateMissionEnd();
      return;
    } else {
      print('⚠️ No next scene and not ending - story stuck!');
      _addFloatingMessage('Your adventure continues...', Colors.green, 1.0);

      // Try to move to next mission if available
      final currentMission = _gameService.currentMission;
      if (currentMission?.nextMissionId != null) {
        print('🚀 Moving to next mission: ${currentMission!.nextMissionId}');

        await Future.delayed(const Duration(milliseconds: 800));
        _gameService.startMission(currentMission.nextMissionId!);

        _addFloatingMessage('New chapter begins!', Colors.purple, 1.2);
      }
    }

    // Reset character emotion for new scene
    _characterEmotion = 'neutral';

    // Fade back in with new content
    _sceneController.reset();
    await _sceneController.forward();

    // Force a rebuild to show the new scene
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _transitionToNextScene() async {
    // Fade out current scene
    await _sceneController.reverse();

    // Update scene data
    _characterEmotion = 'neutral';

    // Fade in new scene
    _sceneController.reset();
    _sceneController.forward();
  }

  void _addFloatingMessage(String text, Color color, double scale) {
    final message = FloatingMessage(
      text: text,
      color: color,
      scale: scale,
      id: DateTime.now().millisecondsSinceEpoch,
    );

    setState(() {
      _floatingMessages.add(message);
    });

    // Remove message after animation
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _floatingMessages.removeWhere((m) => m.id == message.id);
        });
      }
    });
  }

  List<Color> _getBackgroundColors(String backgroundId) {
    final colorMap = {
      'BG_LivingRoom_Cozy': [Colors.blue.shade100, Colors.blue.shade300],
      'BG_Market_Vibrant': [Colors.orange.shade100, Colors.orange.shade300],
      'BG_University_Social': [Colors.purple.shade100, Colors.purple.shade300],
      'BG_Blog_Flashy': [Colors.red.shade100, Colors.red.shade300],
    };

    return colorMap[backgroundId] ??
        [Colors.grey.shade100, Colors.grey.shade300];
  }

  Widget _buildBackground() {
    final scene = _gameService.currentScene;
    if (scene == null) {
      return Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue, Colors.blueAccent],
          ),
        ),
      );
    }

    return AnimatedBuilder(
      animation: _backgroundScale,
      builder: (context, child) {
        return Transform.scale(
          scale: _backgroundScale.value,
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: _getBackgroundColors(scene.backgroundAssetId),
              ),
            ),
            child: _buildParticles(),
          ),
        );
      },
    );
  }

  Widget _buildParticles() {
    return Stack(
      children: List.generate(20, (index) {
        final angle = (index / 20) * 2 * pi;
        final radius = 100.0;
        final x = radius * cos(angle);
        final y = radius * sin(angle);

        return Positioned(
          left: MediaQuery.of(context).size.width / 2 + x - 5,
          top: MediaQuery.of(context).size.height / 2 + y - 5,
          child: Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: Colors.yellow.withOpacity(0.7),
              shape: BoxShape.circle,
            ),
          ),
        );
      }),
    );
  }

  Widget _buildCharacterDisplay() {
    final scene = _gameService.currentScene;
    if (scene == null) return Container();

    // Get character from the GameCharacters collection
    final characterId = scene.characterAssetIds.isNotEmpty
        ? scene.characterAssetIds.first
        : 'CHAR_Mentor';

    final character = GameCharacters.getByStringId(characterId);

    if (character == null) return Container();

    return AnimatedBuilder(
      animation: _characterBounce,
      builder: (context, child) {
        return Transform.scale(
          scale: _characterBounce.value,
          child: Center(
            child: CharacterAvatarWidget(
              character: character,
              emotion: _characterEmotion,
              size: 150,
            ),
          ),
        );
      },
    );
  }

  Widget _buildDialogueBox() {
    final scene = _gameService.currentScene;
    final mission = _gameService.currentMission;

    if (scene == null) {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.95),
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Text(
          'Loading scene...',
          style: TextStyle(
            fontSize: 16,
            color: Colors.black87,
          ),
          textAlign: TextAlign.center,
        ),
      );
    }

    // Use narrator text or fallback to mission description
    final displayText = scene.narratorText.isNotEmpty
        ? scene.narratorText
        : 'Welcome to ${mission?.title ?? 'TruthForge'}! Make your choice below to begin your learning journey.';

    // Add visual styling based on scene type
    Color backgroundColor = Colors.white.withOpacity(0.95);
    Color textColor = Colors.black87;

    // Style outcome scenes differently
    if (scene.id.contains('_S03') || scene.id.contains('_S04')) {
      // This is an outcome/consequence scene
      if (scene.id.contains('S03a') || scene.id.contains('S04b')) {
        // Negative outcome
        backgroundColor = Colors.red.shade50.withOpacity(0.95);
        textColor = Colors.red.shade800;
      } else if (scene.id.contains('S03b') || scene.id.contains('S04a')) {
        // Positive outcome
        backgroundColor = Colors.green.shade50.withOpacity(0.95);
        textColor = Colors.green.shade800;
      }
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
        border: scene.id.contains('_S03') || scene.id.contains('_S04')
            ? Border.all(
                color: scene.id.contains('S03a') || scene.id.contains('S04b')
                    ? Colors.red.shade300
                    : Colors.green.shade300,
                width: 2,
              )
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Scene title for outcome scenes
          if (scene.id.contains('_S03') || scene.id.contains('_S04'))
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: scene.id.contains('S03a') || scene.id.contains('S04b')
                    ? Colors.red.shade100
                    : Colors.green.shade100,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: scene.id.contains('S03a') || scene.id.contains('S04b')
                      ? Colors.red.shade300
                      : Colors.green.shade300,
                ),
              ),
              child: Text(
                scene.id.contains('S03a') || scene.id.contains('S04b')
                    ? '❌ The Consequences'
                    : '✅ The Results',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: scene.id.contains('S03a') || scene.id.contains('S04b')
                      ? Colors.red.shade800
                      : Colors.green.shade800,
                ),
              ),
            ),

          // Main narrator text
          Text(
            displayText,
            style: TextStyle(
              fontSize: 16,
              height: 1.5,
              color: textColor,
              fontWeight: scene.id.contains('_S03') || scene.id.contains('_S04')
                  ? FontWeight.w500
                  : FontWeight.normal,
            ),
            textAlign: TextAlign.center,
          ),

          // Add stat changes info for outcome scenes
          if ((scene.id.contains('_S03') || scene.id.contains('_S04')) &&
              scene.statChanges != null &&
              scene.statChanges!.hasChanges)
            Container(
              margin: const EdgeInsets.only(top: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '📊 Impact on Community:',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 4),
                  if (scene.statChanges!.communityTrust != 0)
                    Text(
                      'Trust: ${scene.statChanges!.communityTrust > 0 ? '+' : ''}${scene.statChanges!.communityTrust}',
                      style: TextStyle(
                        fontSize: 12,
                        color: scene.statChanges!.communityTrust > 0
                            ? Colors.green.shade700
                            : Colors.red.shade700,
                      ),
                    ),
                  if (scene.statChanges!.milScore != 0)
                    Text(
                      'MIL Score: ${scene.statChanges!.milScore > 0 ? '+' : ''}${scene.statChanges!.milScore}',
                      style: TextStyle(
                        fontSize: 12,
                        color: scene.statChanges!.milScore > 0
                            ? Colors.blue.shade700
                            : Colors.orange.shade700,
                      ),
                    ),
                  if (scene.statChanges!.personalIntegrity != 0)
                    Text(
                      'Integrity: ${scene.statChanges!.personalIntegrity > 0 ? '+' : ''}${scene.statChanges!.personalIntegrity}',
                      style: TextStyle(
                        fontSize: 12,
                        color: scene.statChanges!.personalIntegrity > 0
                            ? Colors.purple.shade700
                            : Colors.red.shade700,
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildChoices() {
    final scene = _gameService.currentScene;
    if (scene == null) return Container();

    print('🎯 _buildChoices called for scene: ${scene.id}');
    print('📝 Scene text: ${scene.narratorText}');
    print('🎮 Scene has choices: ${scene.hasChoices}');

    // Show Continue button for outcome scenes (S03, S04, S05+) that don't have choices
    if (scene.id.contains('_S03') ||
        scene.id.contains('_S04') ||
        scene.id.contains('_S05') ||
        scene.id.contains('_S06') ||
        scene.id.contains('_S07')) {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        child: ScaleTransition(
          scale: _continueGlow,
          child: GestureDetector(
            onTap: _onContinuePressed,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF00FF88), Color(0xFF00DD77)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF00FF88).withOpacity(0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.arrow_forward_rounded,
                    color: Colors.white,
                    size: 24,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    scene.id.contains('_S03')
                        ? 'Continue Your Journey'
                        : scene.id.contains('_S04')
                            ? 'Keep Learning'
                            : scene.id.contains('_S05')
                                ? 'Next Lesson'
                                : scene.id.contains('_S06')
                                    ? 'Almost There'
                                    : 'Continue',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.touch_app_rounded,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    if (!scene.hasChoices) {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        child: ElevatedButton(
          onPressed: _isTransitioning
              ? null
              : () async {
                  print('▶️ Continue button pressed - advancing story');
                  setState(() => _isContinuePressed = true);
                  // Continue to next scene if no choices
                  await _continueStory();
                  setState(() => _isContinuePressed = false);
                },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF00FF88),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 4,
            shadowColor: const Color(0xFF00FF88).withOpacity(0.3),
          ),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (_isContinuePressed) ...[
                  const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Loading...',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ] else ...[
                  Text(
                    scene?.nextSceneId != null
                        ? 'Continue Story'
                        : 'Complete Mission',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    scene?.nextSceneId != null
                        ? Icons.arrow_forward
                        : Icons.celebration,
                    size: 20,
                  ),
                  if (scene?.nextSceneId != null) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        'Scene ${_getNextSceneNumber()}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ],
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: scene.choices!.map((choice) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: ChoiceButtonWidget(
              choice: choice,
              onPressed: () => _onChoiceSelected(choice),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildFloatingMessages() {
    return Stack(
      children: _floatingMessages.map((message) {
        return Positioned(
          top: 100 + (_floatingMessages.indexOf(message) * 60),
          left: 20,
          right: 20,
          child: AnimatedOpacity(
            opacity: 1.0,
            duration: const Duration(milliseconds: 300),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: message.color.withOpacity(0.9),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Text(
                message.text,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14 * message.scale,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildTopHUD() {
    final mission = _gameService.currentMission;

    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // Mission info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  mission?.title ?? 'Loading...',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    shadows: [Shadow(color: Colors.black, blurRadius: 4)],
                  ),
                ),
                Text(
                  mission?.milFocus ?? '',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    shadows: [Shadow(color: Colors.black, blurRadius: 2)],
                  ),
                ),
              ],
            ),
          ),

          // Story progress indicator
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.book, size: 16, color: Color(0xFF4A90E2)),
                const SizedBox(width: 4),
                Text(
                  'Scene ${_getCurrentSceneNumber()}',
                  style: const TextStyle(
                    color: Color(0xFF4A90E2),
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                if (_getMissionProgress() > 0) ...[
                  const SizedBox(width: 8),
                  Container(
                    width: 30,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(2),
                    ),
                    child: FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: _getMissionProgress(),
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF4A90E2),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),

          const SizedBox(width: 12),

          // Trust indicator
          AnimatedBuilder(
            animation: _trustGlow,
            builder: (context, child) {
              return Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF00FF88).withOpacity(0.5),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(Icons.people,
                        size: 16, color: Color(0xFF00FF88)),
                    const SizedBox(width: 4),
                    Text(
                      '${_gameService.gameState.communityTrust}',
                      style: const TextStyle(
                        color: Color(0xFF00FF88),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),

          // Close button
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.close, color: Colors.white),
            style: IconButton.styleFrom(
              backgroundColor: Colors.black.withOpacity(0.5),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Animated background
          Positioned.fill(child: _buildBackground()),

          // Main content
          FadeTransition(
            opacity: _sceneOpacity,
            child: SafeArea(
              child: Column(
                children: [
                  // Top HUD
                  _buildTopHUD(),

                  // Character display
                  Expanded(
                    flex: 2,
                    child: _buildCharacterDisplay(),
                  ),

                  // Dialogue box
                  _buildDialogueBox(),

                  // Choices or continue button
                  _buildChoices(),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),

          // Floating messages
          _buildFloatingMessages(),
        ],
      ),
    );
  }

  String _getCurrentSceneNumber() {
    final currentScene = _gameService.currentScene;
    final mission = _gameService.currentMission;

    if (currentScene == null || mission == null) return '?';

    // Extract scene number from scene ID (e.g., 'M00_S01' -> '1')
    final sceneId = currentScene.id;
    final sceneNumber = sceneId.split('_').last.replaceAll('S', '');
    return sceneNumber;
  }

  String _getNextSceneNumber() {
    final currentScene = _gameService.currentScene;

    if (currentScene == null || currentScene.nextSceneId == null) return '?';

    // Extract scene number from next scene ID (e.g., 'M00_S02' -> '2')
    final nextSceneId = currentScene.nextSceneId!;
    final sceneNumber = nextSceneId.split('_').last.replaceAll('S', '');
    return sceneNumber;
  }

  double _getMissionProgress() {
    final mission = _gameService.currentMission;
    final currentScene = _gameService.currentScene;

    if (mission == null || currentScene == null || mission.scenes == null) {
      return 0.0;
    }

    // Find current scene index
    final currentIndex =
        mission.scenes!.indexWhere((scene) => scene.id == currentScene.id);
    if (currentIndex == -1) return 0.0;

    // Calculate progress (current scene / total scenes)
    final totalScenes = mission.scenes!.length;
    return (currentIndex + 1) / totalScenes;
  }

  void _onContinuePressed() {
    final scene = _gameService.currentScene;
    if (scene == null || scene.nextSceneId == null) return;

    print('➡️ Continue pressed - advancing to: ${scene.nextSceneId}');
    _gameService.gameState.currentSceneId = scene.nextSceneId!;

    setState(() {});
    print('✅ Advanced to: ${_gameService.currentScene?.id}');
  }
}
