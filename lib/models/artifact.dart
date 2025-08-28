/// Artifact model for TruthForge artifacts
class Artifact {
  final String id;
  final String title;
  final String description;
  final String type; // 'infographic', 'checklist', 'template', 'flowchart'
  final String assetId;
  final String unlockMissionId;
  final String
      category; // 'verification', 'citizenship', 'manipulation', 'harmony', 'credibility'
  final bool shareable;

  const Artifact({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.assetId,
    required this.unlockMissionId,
    required this.category,
    this.shareable = true,
  });

  /// Get display icon based on type
  String get iconAssetId {
    switch (type) {
      case 'infographic':
        return 'ICON_INFOGRAPHIC';
      case 'checklist':
        return 'ICON_CHECKLIST';
      case 'template':
        return 'ICON_TEMPLATE';
      case 'flowchart':
        return 'ICON_FLOWCHART';
      default:
        return 'ICON_ARTIFACT';
    }
  }

  /// Get category color
  String get categoryColor {
    switch (category) {
      case 'verification':
        return '#00FF88'; // Green
      case 'citizenship':
        return '#4A90E2'; // Blue
      case 'manipulation':
        return '#FF6B6B'; // Red
      case 'harmony':
        return '#9B59B6'; // Purple
      case 'credibility':
        return '#F39C12'; // Orange
      default:
        return '#95A5A6'; // Gray
    }
  }

  /// Get short description for gallery
  String get shortDescription {
    final words = description.split(' ');
    if (words.length <= 10) return description;
    return '${words.take(10).join(' ')}...';
  }

  /// Check if artifact is unlocked
  bool isUnlocked(Set<String> unlockedArtifacts) {
    return unlockedArtifacts.contains(id);
  }
}

/// Predefined artifacts from the design document
class GameArtifacts {
  static const truthShield = Artifact(
    id: 'ARTIFACT_TruthShield',
    title: 'Truth Shield: 3 Steps to Verify Info',
    description:
        'A comprehensive guide showing the three essential steps to verify information before sharing: Check the Source, Cross-Reference, and Confirm with Experts.',
    type: 'infographic',
    assetId: 'ARTIFACT_TruthShield',
    unlockMissionId: 'M01',
    category: 'verification',
  );

  static const deepfakeKit = Artifact(
    id: 'ARTIFACT_DeepfakeKit',
    title: 'Deepfake Detective Kit',
    description:
        'Essential checklist for identifying manipulated images and videos, including lighting inconsistencies, edge artifacts, and source verification techniques.',
    type: 'checklist',
    assetId: 'ARTIFACT_DeepfakeKit',
    unlockMissionId: 'M02',
    category: 'verification',
  );

  static const emotionalShield = Artifact(
    id: 'ARTIFACT_EmotionalShield',
    title: 'Emotional Shield Guide',
    description:
        'Learn to recognize clickbait techniques and emotional manipulation tactics used to influence sharing behavior and decision-making.',
    type: 'infographic',
    assetId: 'ARTIFACT_EmotionalShield',
    unlockMissionId: 'M03',
    category: 'manipulation',
  );

  static const harmonyMessage = Artifact(
    id: 'ARTIFACT_HarmonyMessage',
    title: 'Community Harmony Message',
    description:
        'Template messages designed to de-escalate misinformation conflicts and promote constructive dialogue within community groups.',
    type: 'template',
    assetId: 'ARTIFACT_HarmonyMessage',
    unlockMissionId: 'M01',
    category: 'harmony',
  );

  static const sourceSorter = Artifact(
    id: 'ARTIFACT_SourceSorter',
    title: 'The Source Sorter',
    description:
        'Interactive flowchart to help evaluate information sources based on credibility factors, bias indicators, and verification requirements.',
    type: 'flowchart',
    assetId: 'ARTIFACT_SourceSorter',
    unlockMissionId: 'M02',
    category: 'credibility',
  );

  /// Get all artifacts
  static List<Artifact> get all => [
        truthShield,
        deepfakeKit,
        emotionalShield,
        harmonyMessage,
        sourceSorter,
      ];

  /// Get artifact by ID
  static Artifact? getById(String id) {
    return all.firstWhere((artifact) => artifact.id == id);
  }

  /// Get artifacts by category
  static List<Artifact> getByCategory(String category) {
    return all.where((artifact) => artifact.category == category).toList();
  }

  /// Get artifacts unlocked in mission
  static List<Artifact> getByMission(String missionId) {
    return all
        .where((artifact) => artifact.unlockMissionId == missionId)
        .toList();
  }

  /// Get categories
  static List<String> get categories => [
        'verification',
        'citizenship',
        'manipulation',
        'harmony',
        'credibility',
      ];

  /// Get category display name
  static String getCategoryDisplayName(String category) {
    switch (category) {
      case 'verification':
        return 'Verification Tools';
      case 'citizenship':
        return 'Digital Citizenship';
      case 'manipulation':
        return 'Bias & Manipulation';
      case 'harmony':
        return 'Community Harmony';
      case 'credibility':
        return 'Source Credibility';
      default:
        return category;
    }
  }
}
