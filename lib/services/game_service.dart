import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:truthforge/models/game_state.dart';
import 'package:truthforge/models/character.dart';
import 'package:truthforge/models/mission.dart';
import 'package:truthforge/models/artifact.dart';
import 'package:truthforge/data/missions_data.dart';

/// Game service for managing TruthForge game state and data
class GameService {
  static GameService? _instance;
  static GameService get instance => _instance ??= GameService._();

  GameService._();

  GameState _gameState = GameState();
  final Map<String, Mission> _missions = {};
  final Map<String, AnimationSpec> _animations = {};

  /// Get current game state
  GameState get gameState => _gameState;

  /// Get all missions
  Map<String, Mission> get missions => _missions;

  /// Get current mission
  Mission? get currentMission => _missions[_gameState.currentMissionId];

  /// Get current scene
  Scene? get currentScene {
    final mission = currentMission;
    if (mission == null) return null;
    return mission.getScene(_gameState.currentSceneId);
  }

  /// Initialize the game service
  Future<void> initialize() async {
    await _loadMissions();
    await _loadAnimations();
    _initializeGameState();
  }

  /// Start a specific mission
  void startMission(String missionId) {
    if (_missions.containsKey(missionId)) {
      _gameState.currentMissionId = missionId;
      _gameState.currentSceneId = 'S01'; // Start with first scene
      _gameState.saveState();
    }
  }

  /// Load missions data
  Future<void> _loadMissions() async {
    // For now, use the predefined missions data
    // In a full implementation, this would load from JSON files
    final missionsData = MissionsData.getAllMissions();

    for (final mission in missionsData) {
      _missions[mission.id] = mission;
    }
  }

  /// Load animations data
  Future<void> _loadAnimations() async {
    // Initialize default animations
    _animations['scene_transition'] = AnimationSpec(
      duration: 600,
      curve: 'easeInOut',
    );
    _animations['character_emotion'] = AnimationSpec(
      duration: 400,
      curve: 'elasticOut',
    );
    _animations['trust_change'] = AnimationSpec(
      duration: 500,
      curve: 'easeInOut',
    );
  }

  /// Initialize game state
  void _initializeGameState() {
    // Set initial values if not already set
    if (_gameState.currentMissionId.isEmpty && _missions.isNotEmpty) {
      _gameState.currentMissionId = 'M00'; // Tutorial mission
      _gameState.currentSceneId = 'S01';
      _gameState.saveState();
    }
  }

  /// Make a choice in the current scene
  void makeChoice(String choiceId) {
    print('🎯 GameService.makeChoice: $choiceId');
    final scene = currentScene;
    print('📄 Current scene: ${scene?.id}');

    if (scene != null) {
      final choice = scene.choices?.firstWhere(
        (c) => c.id == choiceId,
        orElse: () => const Choice(
          id: '',
          text: '',
          emoji: '❓',
          nextSceneId: '',
          statChanges: StatChanges(),
        ),
      );

      print(
          '🎲 Found choice: ${choice?.id}, next scene: ${choice?.nextSceneId}');

      if (choice != null && choice.id.isNotEmpty) {
        // Apply stat changes
        print(
            '📊 Before: Trust=${_gameState.communityTrust}, Score=${_gameState.milScore}, Integrity=${_gameState.personalIntegrity}');
        _gameState.communityTrust += choice.statChanges.communityTrust;
        _gameState.milScore += choice.statChanges.milScore;
        _gameState.personalIntegrity += choice.statChanges.personalIntegrity;

        // Ensure values stay within bounds
        _gameState.communityTrust = _gameState.communityTrust.clamp(0, 100);
        _gameState.milScore = _gameState.milScore.clamp(0, 99999);
        _gameState.personalIntegrity =
            _gameState.personalIntegrity.clamp(0, 100);
        print(
            '📊 After: Trust=${_gameState.communityTrust}, Score=${_gameState.milScore}, Integrity=${_gameState.personalIntegrity}');

        // Move to next scene if available
        if (choice.nextSceneId != null && choice.nextSceneId!.isNotEmpty) {
          print('🔄 Moving to next scene: ${choice.nextSceneId}');
          _gameState.currentSceneId = choice.nextSceneId!;
        } else {
          print('⚠️ No next scene ID found');
        }

        _gameState.saveState();
        print('💾 Game state saved');
      } else {
        print('❌ Invalid choice or empty choice ID');
      }
    } else {
      print('❌ No current scene found');
    }
  }

  /// Complete current mission
  void completeCurrentMission() {
    final mission = currentMission;
    if (mission != null) {
      _gameState.completedMissions.add(mission.id);

      // Award XP based on mission completion
      _gameState.xpProgress += 25;
      if (_gameState.xpProgress >= 100) {
        _gameState.milLevel += 1;
        _gameState.xpProgress = 0;
      }

      _gameState.saveState();
    }
  }

  /// Unlock artifact
  void unlockArtifact(String artifactId) {
    if (!_gameState.unlockedArtifacts.contains(artifactId)) {
      _gameState.unlockedArtifacts.add(artifactId);
      _gameState.saveState();
    }
  }

  /// Get unlocked artifacts
  List<Artifact> getUnlockedArtifacts() {
    return _gameState.unlockedArtifacts
        .map((id) => MissionsData.getArtifactById(id))
        .where((artifact) => artifact != null)
        .cast<Artifact>()
        .toList();
  }

  /// Get animation spec by ID
  AnimationSpec? getAnimationSpec(String animationId) {
    return _animations[animationId];
  }
}

/// Animation specification
class AnimationSpec {
  final int duration;
  final String curve;

  AnimationSpec({
    required this.duration,
    required this.curve,
  });
}
