import 'package:flutter/material.dart';
import 'package:truthforge/services/game_service.dart';
import 'package:truthforge/models/artifact.dart';

/// Artifact gallery screen for viewing unlocked artifacts
class ArtifactGalleryScreen extends StatelessWidget {
  const ArtifactGalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gameService = GameService.instance;
    final unlockedArtifacts = gameService.getUnlockedArtifacts();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Artifact Gallery'),
        backgroundColor: const Color(0xFF00FF88),
      ),
      body: unlockedArtifacts.isEmpty
          ? const Center(
              child: Text(
                  'No artifacts unlocked yet. Complete missions to unlock tools!'),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.8,
              ),
              itemCount: unlockedArtifacts.length,
              itemBuilder: (context, index) {
                final artifact = unlockedArtifacts[index];
                return _ArtifactCard(artifact: artifact);
              },
            ),
    );
  }
}

class _ArtifactCard extends StatelessWidget {
  final Artifact artifact;

  const _ArtifactCard({required this.artifact});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: Color(int.parse(
                        artifact.categoryColor.replaceAll('#', '0xFF')))
                    .withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                _getArtifactIcon(artifact.type),
                color: Color(
                    int.parse(artifact.categoryColor.replaceAll('#', '0xFF'))),
                size: 30,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              artifact.title,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),
            Text(
              artifact.shortDescription,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                  ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Color(int.parse(
                        artifact.categoryColor.replaceAll('#', '0xFF')))
                    .withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                artifact.category,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Color(int.parse(
                          artifact.categoryColor.replaceAll('#', '0xFF'))),
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getArtifactIcon(String type) {
    switch (type) {
      case 'infographic':
        return Icons.image;
      case 'checklist':
        return Icons.checklist;
      case 'template':
        return Icons.description;
      case 'flowchart':
        return Icons.account_tree;
      default:
        return Icons.inventory_2;
    }
  }
}
