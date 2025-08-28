import 'package:flutter/material.dart';
import 'package:truthforge/models/world_3d.dart';

/// Mini Map Widget for 3D World Navigation
class MiniMapWidget extends StatelessWidget {
  final TruthForge3DWorld game;

  const MiniMapWidget({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.8),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF00FF88).withOpacity(0.5),
        ),
      ),
      child: Stack(
        children: [
          // World representation
          Center(
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.3),
                borderRadius: BorderRadius.circular(50),
              ),
              child: Stack(
                children: [
                  // Player position
                  Positioned(
                    left: 45,
                    top: 45,
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: const BoxDecoration(
                        color: Color(0xFF00FF88),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),

                  // Buildings (simplified)
                  ..._buildMiniMapBuildings(),
                ],
              ),
            ),
          ),

          // Mini map label
          Positioned(
            bottom: 5,
            left: 5,
            child: Text(
              'MAP',
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 8,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildMiniMapBuildings() {
    return [
      // Market
      Positioned(
        left: 20,
        top: 20,
        child: Container(
          width: 8,
          height: 8,
          color: const Color(0xFF8B4513),
        ),
      ),

      // University
      Positioned(
        left: 70,
        top: 30,
        child: Container(
          width: 10,
          height: 6,
          color: const Color(0xFF4169E1),
        ),
      ),

      // Social Hub
      Positioned(
        left: 40,
        bottom: 20,
        child: Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: const Color(0xFF9932CC),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF9932CC).withOpacity(0.5),
                blurRadius: 3,
              ),
            ],
          ),
        ),
      ),
    ];
  }
}
