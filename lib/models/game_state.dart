/// Game state model for TruthForge
class GameState {
  /// Community Trust: Represents the health and resilience of the community's
  /// information ecosystem (0-100)
  int communityTrust;

  /// MIL Score: Personal experience points in Media and Information Literacy
  int milScore;

  /// Personal Integrity: Measures ethical choices (0-100)
  int personalIntegrity;

  /// Current mission ID
  String currentMissionId;

  /// Current scene ID
  String currentSceneId;

  /// Unlocked artifacts (artifact IDs)
  Set<String> unlockedArtifacts;

  /// Completed missions (mission IDs)
  Set<String> completedMissions;

  /// Whether tutorial is complete
  bool tutorialComplete;

  GameState({
    this.communityTrust = 50,
    this.milScore = 0,
    this.personalIntegrity = 50,
    this.currentMissionId = 'M00',
    this.currentSceneId = 'M00_S01',
    Set<String>? unlockedArtifacts,
    Set<String>? completedMissions,
    this.tutorialComplete = false,
  })  : unlockedArtifacts = unlockedArtifacts ?? {},
        completedMissions = completedMissions ?? {};

  /// Create a copy with updated values
  GameState copyWith({
    int? communityTrust,
    int? milScore,
    int? personalIntegrity,
    String? currentMissionId,
    String? currentSceneId,
    Set<String>? unlockedArtifacts,
    Set<String>? completedMissions,
    bool? tutorialComplete,
  }) {
    return GameState(
      communityTrust: communityTrust ?? this.communityTrust,
      milScore: milScore ?? this.milScore,
      personalIntegrity: personalIntegrity ?? this.personalIntegrity,
      currentMissionId: currentMissionId ?? this.currentMissionId,
      currentSceneId: currentSceneId ?? this.currentSceneId,
      unlockedArtifacts: unlockedArtifacts ?? this.unlockedArtifacts,
      completedMissions: completedMissions ?? this.completedMissions,
      tutorialComplete: tutorialComplete ?? this.tutorialComplete,
    );
  }

  /// Get trust level description
  String get trustLevelDescription {
    if (communityTrust >= 80) return 'Excellent';
    if (communityTrust >= 60) return 'Good';
    if (communityTrust >= 40) return 'Fair';
    if (communityTrust >= 20) return 'Poor';
    return 'Critical';
  }

  /// MIL level (can be set independently)
  int _milLevel = 1;

  /// Get MIL level based on score
  int get milLevel => _milLevel;

  /// Set MIL level
  set milLevel(int value) {
    _milLevel = value > 0 ? value : 1;
  }

  /// XP progress to next level (0-99)
  int _xpProgress = 0;

  /// Get XP progress to next level
  int get xpProgress => _xpProgress;

  /// Set XP progress to next level
  set xpProgress(int value) {
    _xpProgress = value.clamp(0, 99);
  }

  /// Get integrity level description
  String get integrityLevelDescription {
    if (personalIntegrity >= 80) return 'Exemplary';
    if (personalIntegrity >= 60) return 'Strong';
    if (personalIntegrity >= 40) return 'Moderate';
    if (personalIntegrity >= 20) return 'Questionable';
    return 'Concerning';
  }

  /// Save game state (placeholder for future persistence)
  void saveState() {
    // TODO: Implement persistence with shared preferences or database
    // For now, this is a placeholder
    print(
        'Game state saved: Trust=$communityTrust, Score=$milScore, Integrity=$personalIntegrity');
  }
}
