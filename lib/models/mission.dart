/// Mission model for TruthForge missions
class Mission {
  final String id;
  final String title;
  final String milFocus;
  final String unlockRequirement;
  final String setting;
  final int initialTrust;
  final List<Scene> scenes;
  final List<String> characters;
  final String? nextMissionId;

  const Mission({
    required this.id,
    required this.title,
    required this.milFocus,
    required this.unlockRequirement,
    required this.setting,
    required this.initialTrust,
    required this.scenes,
    required this.characters,
    this.nextMissionId,
  });

  /// Get scene by ID
  Scene? getScene(String sceneId) {
    return scenes.firstWhere((scene) => scene.id == sceneId);
  }

  /// Get first scene
  Scene? get firstScene => scenes.isNotEmpty ? scenes.first : null;

  /// Check if mission is tutorial
  bool get isTutorial => id == 'M00';

  /// Check if mission is completed
  bool isCompleted(Set<String> completedMissions) {
    return completedMissions.contains(id);
  }
}

/// Scene model for mission scenes
class Scene {
  final String id;
  final String backgroundAssetId;
  final List<String> characterAssetIds;
  final String narratorText;
  final List<Choice>? choices;
  final StatChanges? statChanges;
  final String? milLesson;
  final String? artifactUnlocked;
  final String? nextSceneId;
  final bool isEnding;

  const Scene({
    required this.id,
    required this.backgroundAssetId,
    required this.characterAssetIds,
    required this.narratorText,
    this.choices,
    this.statChanges,
    this.milLesson,
    this.artifactUnlocked,
    this.nextSceneId,
    this.isEnding = false,
  });

  /// Check if scene has choices
  bool get hasChoices => choices != null && choices!.isNotEmpty;

  /// Check if scene is a choice scene
  bool get isChoiceScene => hasChoices;

  /// Check if scene has stat changes
  bool get hasStatChanges => statChanges != null;

  /// Check if scene unlocks artifact
  bool get unlocksArtifact => artifactUnlocked != null;

  /// Get choice by ID
  Choice? getChoice(String choiceId) {
    if (choices == null) return null;
    return choices!.firstWhere((choice) => choice.id == choiceId);
  }
}

/// Choice model for scene choices
class Choice {
  final String id;
  final String text;
  final String emoji;
  final String nextSceneId;
  final StatChanges statChanges;
  final bool isCorrectChoice;

  const Choice({
    required this.id,
    required this.text,
    required this.emoji,
    required this.nextSceneId,
    required this.statChanges,
    this.isCorrectChoice = false,
  });

  /// Get display text with emoji
  String get displayText => '$emoji $text';
}

/// Stat changes model for choice consequences
class StatChanges {
  final int communityTrust;
  final int milScore;
  final int personalIntegrity;

  const StatChanges({
    this.communityTrust = 0,
    this.milScore = 0,
    this.personalIntegrity = 0,
  });

  /// Check if any stats change
  bool get hasChanges =>
      communityTrust != 0 || milScore != 0 || personalIntegrity != 0;

  /// Create stat changes from map
  factory StatChanges.fromMap(Map<String, dynamic> map) {
    return StatChanges(
      communityTrust: map['trust'] ?? 0,
      milScore: map['milScore'] ?? 0,
      personalIntegrity: map['integrity'] ?? 0,
    );
  }

  /// Convert to map
  Map<String, dynamic> toMap() {
    return {
      'trust': communityTrust,
      'milScore': milScore,
      'integrity': personalIntegrity,
    };
  }

  /// Get description of changes
  String get description {
    final changes = <String>[];
    if (communityTrust != 0) {
      changes.add('Trust ${communityTrust > 0 ? '+' : ''}$communityTrust');
    }
    if (milScore != 0) {
      changes.add('MIL ${milScore > 0 ? '+' : ''}$milScore');
    }
    if (personalIntegrity != 0) {
      changes.add(
          'Integrity ${personalIntegrity > 0 ? '+' : ''}$personalIntegrity');
    }
    return changes.isEmpty ? 'No changes' : changes.join(', ');
  }
}

/// Animation model for UI effects
class AnimationSpec {
  final String id;
  final String target;
  final double duration;
  final List<AnimationAction> actions;
  final String easing;

  const AnimationSpec({
    required this.id,
    required this.target,
    required this.duration,
    required this.actions,
    this.easing = 'easeOutCubic',
  });
}

/// Animation action model
class AnimationAction {
  final String type;
  final Map<String, dynamic> parameters;

  const AnimationAction({
    required this.type,
    this.parameters = const {},
  });

  /// Create fill action
  factory AnimationAction.fill({String easing = 'easeOutCubic'}) {
    return AnimationAction(
      type: 'fill',
      parameters: {'easing': easing},
    );
  }

  /// Create color action
  factory AnimationAction.color({
    required String from,
    required String to,
  }) {
    return AnimationAction(
      type: 'color',
      parameters: {'from': from, 'to': to},
    );
  }

  /// Create glow action
  factory AnimationAction.glow({
    required int radius,
    required double frequency,
  }) {
    return AnimationAction(
      type: 'glow',
      parameters: {'radius': radius, 'frequency': frequency},
    );
  }

  /// Create particles action
  factory AnimationAction.particles({
    required String count,
    required String direction,
  }) {
    return AnimationAction(
      type: 'particles',
      parameters: {'count': count, 'direction': direction},
    );
  }
}
