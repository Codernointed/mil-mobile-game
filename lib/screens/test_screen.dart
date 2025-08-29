import 'package:flutter/material.dart';
import 'package:truthforge/services/game_service.dart';
import 'package:truthforge/screens/game_screen.dart';
import 'package:truthforge/screens/world_3d_screen.dart';

/// Test screen to debug app flow
class TestScreen extends StatelessWidget {
  const TestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TruthForge Debug'),
        backgroundColor: const Color(0xFF00FF88),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'TruthForge Debug Menu',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),

            // Test Story Mode
            ElevatedButton.icon(
              onPressed: () async {
                print('🧪 Testing Story Mode...');
                final gameService = GameService.instance;
                await gameService.initialize();

                // Start fresh
                gameService.gameState.currentMissionId = 'M00';
                gameService.gameState.currentSceneId = 'M00_S01';

                print('📄 Starting scene: ${gameService.currentScene?.id}');
                print(
                    '📝 Scene text: ${gameService.currentScene?.narratorText}');
                print(
                    '🎯 Has choices: ${gameService.currentScene?.hasChoices}');
                print(
                    '🔗 Next scene: ${gameService.currentScene?.nextSceneId}');

                if (context.mounted) {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const GameScreen()),
                  );
                }
              },
              icon: const Icon(Icons.book),
              label: const Text('Test Story Mode'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00FF88),
                padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),

            const SizedBox(height: 20),

            // Test 3D World
            ElevatedButton.icon(
              onPressed: () {
                print('🧪 Testing 3D World...');
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const World3DScreen()),
                );
              },
              icon: const Icon(Icons.public),
              label: const Text('Test 3D World'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4A90E2),
                padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),

            const SizedBox(height: 20),

            // Test Game Service
            ElevatedButton.icon(
              onPressed: () async {
                print('🧪 Testing Game Service...');
                final gameService = GameService.instance;
                await gameService.initialize();

                print('📊 Missions loaded: ${gameService.missions.length}');
                print('🎯 Current mission: ${gameService.currentMission?.id}');
                print('📄 Current scene: ${gameService.currentScene?.id}');
                print(
                    '💰 Stats: Trust=${gameService.gameState.communityTrust}, Score=${gameService.gameState.milScore}');

                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content:
                          Text('Check console for game service debug info'),
                      duration: Duration(seconds: 3),
                    ),
                  );
                }
              },
              icon: const Icon(Icons.settings),
              label: const Text('Test Game Service'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF9B59B6),
                padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),

            const SizedBox(height: 40),

            // Instructions
            Container(
              padding: const EdgeInsets.all(20),
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: const Column(
                children: [
                  Text(
                    'Debug Instructions:',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 10),
                  Text(
                    '1. Open browser DevTools (F12)\n'
                    '2. Check Console tab for debug logs\n'
                    '3. Test each button and watch logs\n'
                    '4. Report any errors or missing logs',
                    style: TextStyle(fontSize: 14),
                    textAlign: TextAlign.left,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
