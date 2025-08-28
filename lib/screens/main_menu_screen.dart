import 'package:flutter/material.dart';
import 'package:truthforge/screens/game_screen.dart';
import 'package:truthforge/screens/world_3d_screen.dart';
import 'package:truthforge/screens/artifact_gallery_screen.dart';
import 'package:truthforge/screens/settings_screen.dart';
import 'package:truthforge/screens/test_screen.dart';
import 'package:truthforge/services/game_service.dart';
import 'package:truthforge/widgets/trust_bar_widget.dart';

/// Main menu screen for TruthForge
class MainMenuScreen extends StatefulWidget {
  const MainMenuScreen({super.key});

  @override
  State<MainMenuScreen> createState() => _MainMenuScreenState();
}

class _MainMenuScreenState extends State<MainMenuScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _navigateToGame() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const GameScreen()),
    );
  }

  void _navigateToArtifacts() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const ArtifactGalleryScreen()),
    );
  }

  void _navigateTo3DWorld() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const World3DScreen()),
    );
  }

  void _navigateToSettings() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const SettingsScreen()),
    );
  }

  void _navigateToTest() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const TestScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final gameService = GameService.instance;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF00FF88).withOpacity(0.1),
              const Color(0xFF4A90E2).withOpacity(0.1),
              const Color(0xFFF39C12).withOpacity(0.1),
            ],
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Column(
              children: [
                // Trust bar at the top
                Container(
                  padding: const EdgeInsets.all(16),
                  child: TrustBarWidget(
                    trust: gameService.gameState.communityTrust,
                    showDetails: true,
                  ),
                ),

                // Main content
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Title
                        Text(
                          'TruthForge',
                          style: Theme.of(context)
                              .textTheme
                              .displayLarge
                              ?.copyWith(
                                color: const Color(0xFF00FF88),
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '3D Open World Adventure',
                          style:
                              Theme.of(context).textTheme.titleLarge?.copyWith(
                                    color: Colors.grey[700],
                                  ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Explore • Learn • Choose Your Path',
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: const Color(0xFF4A90E2),
                                    fontWeight: FontWeight.w500,
                                  ),
                        ),
                        const SizedBox(height: 60),

                        // Stats display
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 10,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildStatItem(
                                context,
                                'Level ${gameService.gameState.milLevel}',
                                '${gameService.gameState.xpProgress}/100 XP',
                                Icons.star,
                                const Color(0xFFF39C12),
                              ),
                              _buildStatItem(
                                context,
                                'Integrity',
                                gameService.gameState.integrityLevelDescription,
                                Icons.shield,
                                const Color(0xFF00FF88),
                              ),
                              _buildStatItem(
                                context,
                                'Artifacts',
                                '${gameService.getUnlockedArtifacts().length}',
                                Icons.inventory,
                                const Color(0xFF9B59B6),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 60),

                        // Menu buttons
                        _buildMenuButton(
                          context,
                          'Story Mode',
                          Icons.book,
                          _navigateToGame,
                          const Color(0xFF00FF88),
                        ),

                        const SizedBox(height: 16),

                        _buildMenuButton(
                          context,
                          '3D Open World',
                          Icons.public,
                          _navigateTo3DWorld,
                          const Color(0xFF4A90E2),
                        ),

                        const SizedBox(height: 16),

                        if (gameService.gameState.completedMissions.isNotEmpty)
                          _buildMenuButton(
                            context,
                            'Continue Journey',
                            Icons.refresh,
                            _navigateToGame,
                            const Color(0xFF228B22),
                          ),

                        const SizedBox(height: 16),

                        _buildMenuButton(
                          context,
                          'Artifact Gallery',
                          Icons.inventory_2,
                          _navigateToArtifacts,
                          const Color(0xFF9B59B6),
                        ),

                        const SizedBox(height: 16),

                        _buildMenuButton(
                          context,
                          'Settings',
                          Icons.settings,
                          _navigateToSettings,
                          const Color(0xFF95A5A6),
                        ),

                        const SizedBox(height: 16),

                        _buildMenuButton(
                          context,
                          'Debug Tools',
                          Icons.bug_report,
                          _navigateToTest,
                          const Color(0xFFFF6B6B),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color color,
  ) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: color,
            size: 24,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        Text(
          subtitle,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey[600],
              ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildMenuButton(
    BuildContext context,
    String text,
    IconData icon,
    VoidCallback onPressed,
    Color color,
  ) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(text),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 4,
          shadowColor: color.withOpacity(0.3),
        ),
      ),
    );
  }
}
