import 'package:flutter/material.dart';
import 'package:truthforge/models/character.dart';

/// Character avatar widget for displaying game characters
class CharacterAvatarWidget extends StatelessWidget {
  final GameCharacter character;
  final double size;
  final String? emotion;
  final bool showName;

  const CharacterAvatarWidget({
    super.key,
    required this.character,
    this.size = 80,
    this.emotion,
    this.showName = false,
  });

  @override
  Widget build(BuildContext context) {
    final assetId = emotion != null
        ? character.getAssetId(emotion!)
        : character.neutralAssetId;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: _getEmotionColor(),
                width: 3,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 8,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: ClipOval(
              child: Container(
                color: _getSkinToneColor(),
                child: Center(
                  child: Text(
                    character.name.split(' ').map((word) => word[0]).join(''),
                    style: TextStyle(
                      fontSize: size * 0.3,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
          if (showName) ...[
            const SizedBox(height: 8),
            Text(
              character.name,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }

  Color _getSkinToneColor() {
    switch (character.skinTone) {
      case 'warm':
        return const Color(0xFFD4A574);
      case 'warm brown':
        return const Color(0xFFC4915C);
      case 'rich brown':
        return const Color(0xFF8B4513);
      case 'medium brown':
        return const Color(0xFFA0522D);
      case 'deep brown':
        return const Color(0xFF654321);
      default:
        return const Color(0xFFD4A574);
    }
  }

  Color _getEmotionColor() {
    switch (emotion) {
      case 'joyful':
        return const Color(0xFF00FF88);
      case 'worried':
        return const Color(0xFFFFA726);
      case 'cheerful':
        return const Color(0xFF00FF88);
      case 'distraught':
        return const Color(0xFFFF7043);
      case 'curious':
        return const Color(0xFF4A90E2);
      case 'confident':
        return const Color(0xFF00FF88);
      case 'sad':
        return const Color(0xFFFF7043);
      case 'wise':
        return const Color(0xFF9B59B6);
      case 'neutral':
      default:
        return const Color(0xFF95A5A6);
    }
  }
}

/// Character portrait with detailed information
class CharacterPortraitWidget extends StatelessWidget {
  final GameCharacter character;
  final double size;
  final VoidCallback? onTap;

  const CharacterPortraitWidget({
    super.key,
    required this.character,
    this.size = 120,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CharacterAvatarWidget(
              character: character,
              size: size * 0.6,
              showName: false,
            ),
            const SizedBox(height: 12),
            Text(
              character.name,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              character.role,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                  ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

/// Character dialogue bubble
class CharacterDialogueWidget extends StatelessWidget {
  final GameCharacter character;
  final String text;
  final bool isOnLeft;

  const CharacterDialogueWidget({
    super.key,
    required this.character,
    required this.text,
    this.isOnLeft = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment:
          isOnLeft ? MainAxisAlignment.start : MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isOnLeft) ...[
          CharacterAvatarWidget(
            character: character,
            size: 50,
            showName: false,
          ),
          const SizedBox(width: 12),
        ],
        Flexible(
          child: Container(
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: isOnLeft ? Colors.white : const Color(0xFF00FF88),
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(16),
                topRight: const Radius.circular(16),
                bottomLeft: isOnLeft ? Radius.zero : const Radius.circular(16),
                bottomRight: isOnLeft ? const Radius.circular(16) : Radius.zero,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: isOnLeft ? Colors.black : Colors.white,
                  ),
            ),
          ),
        ),
        if (!isOnLeft) ...[
          const SizedBox(width: 12),
          CharacterAvatarWidget(
            character: character,
            size: 50,
            showName: false,
          ),
        ],
      ],
    );
  }
}
