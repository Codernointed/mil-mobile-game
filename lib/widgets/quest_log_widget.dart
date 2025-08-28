import 'package:flutter/material.dart';
import 'package:truthforge/models/world_3d.dart';

/// Quest Log Widget for Mission Tracking
class QuestLogWidget extends StatelessWidget {
  final TruthForge3DWorld game;

  const QuestLogWidget({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      height: 200,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.9),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF00FF88).withOpacity(0.5),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: Color(0xFF00FF88),
                  width: 1,
                ),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.book,
                  color: Color(0xFF00FF88),
                  size: 20,
                ),
                const SizedBox(width: 8),
                const Text(
                  'Active Quests',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // Quest List
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(12),
              children: [
                _buildQuestItem(
                  'The Tomato Scare',
                  'Investigate the market rumors',
                  0.3,
                ),
                _buildQuestItem(
                  'The Doctored Photo',
                  'Verify the viral image',
                  0.0,
                ),
                _buildQuestItem(
                  'The Clickbait Cure',
                  'Evaluate health claims',
                  0.0,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestItem(String title, String description, double progress) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            description,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 10,
            ),
          ),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.grey.withOpacity(0.3),
            valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF00FF88)),
          ),
        ],
      ),
    );
  }
}
