import 'package:flutter/material.dart';
import 'package:flame/game.dart';
import 'package:truthforge/models/world_3d.dart';

/// Simple 3D World Screen
class World3DScreen extends StatefulWidget {
  const World3DScreen({super.key});

  @override
  State<World3DScreen> createState() => _World3DScreenState();
}

class _World3DScreenState extends State<World3DScreen> {
  TruthForge3DWorld? game;
  bool _showHUD = true;

  @override
  void initState() {
    super.initState();
    _initializeGame();
  }

  void _initializeGame() {
    // Initialize game synchronously
    game = TruthForge3DWorld();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TruthForge 3D World'),
        backgroundColor: const Color(0xFF00FF88),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Stack(
        children: [
          // 3D Game World with Tap Interaction
          Positioned.fill(
            child: game != null
                ? GestureDetector(
                    onTapDown: (details) {
                      _handleTapInteraction(details.localPosition);
                    },
                    child: GameWidget(game: game!),
                  )
                : const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 20),
                        Text('Loading 3D World...'),
                      ],
                    ),
                  ),
          ),

          // Simple info panel
          if (_showHUD)
            Positioned(
              top: 80,
              left: 10,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'Tap NPCs to talk!\n🏪 Market Vendor\n👥 Community Leader\n🎓 Teacher',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // Simple tap handling
  void _handleTapInteraction(Offset tapPoint) {
    if (game != null) {
      game!.handleTapAtPoint(Vector2(tapPoint.dx, tapPoint.dy));
    }
  }
}
