import 'package:truthforge/models/artifact.dart';
import 'package:truthforge/models/mission.dart';

/// Missions data for TruthForge based on the design document
class MissionsData {
  static List<Mission> getAllMissions() {
    return [
      _tutorialMission,
      _tomatoScareMission,
      _doctoredPhotoMission,
      _clickbaitCureMission,
    ];
  }

  static Artifact? getArtifactById(String artifactId) {
    try {
      return _allArtifacts.firstWhere(
        (artifact) => artifact.id == artifactId,
      );
    } catch (e) {
      return null;
    }
  }

  /// Tutorial Mission (M00: The First Ripple)
  static final Mission _tutorialMission = Mission(
    id: 'M00',
    title: 'The First Ripple',
    milFocus: 'Introduction to MIL',
    unlockRequirement: 'Always available',
    setting: 'Living Room',
    initialTrust: 50,
    characters: ['CHAR_Auntie', 'CHAR_Mentor'],
    scenes: [
      Scene(
        id: 'M00_S01',
        backgroundAssetId: 'BG_LivingRoom_Cozy',
        characterAssetIds: ['CHAR_Auntie_Joyful'],
        narratorText:
            'Your favorite Auntie forwards you a message in the family group chat: "AMAZING NEWS! Drinking blended onions with honey cures all viruses instantly! Share this to save a life!"',
        nextSceneId: 'M00_S02',
      ),
      Scene(
        id: 'M00_S02',
        backgroundAssetId: 'BG_LivingRoom_Cozy',
        characterAssetIds: ['CHAR_Auntie_Joyful'],
        narratorText: 'What do you do?',
        choices: [
          Choice(
            id: 'M00_C01',
            text: 'Share Immediately',
            emoji: '❤️',
            nextSceneId: 'M00_S03a',
            statChanges: const StatChanges(
              communityTrust: -20,
              milScore: 5,
              personalIntegrity: -15,
            ),
          ),
          Choice(
            id: 'M00_C02',
            text: 'Hmm, Let\'s Check This',
            emoji: '🤔',
            nextSceneId: 'M00_S03b',
            statChanges: const StatChanges(
              communityTrust: 10,
              milScore: 10,
              personalIntegrity: 5,
            ),
            isCorrectChoice: true,
          ),
          Choice(
            id: 'M00_C03',
            text: 'Ignore',
            emoji: '🙄',
            nextSceneId: 'M00_S03b', // Same as checking for simplicity
            statChanges: const StatChanges(
              milScore: 2,
            ),
          ),
        ],
      ),
      Scene(
        id: 'M00_S03a',
        backgroundAssetId: 'BG_LivingRoom_Cozy',
        characterAssetIds: ['CHAR_Auntie_Worried'],
        narratorText:
            'The message spreads like wildfire. Later, you hear some elderly neighbors got sick from trying the "cure" and not going to the doctor. Your good intentions accidentally caused harm.',
        statChanges: const StatChanges(
          communityTrust: -20,
          milScore: 5,
          personalIntegrity: -15,
        ),
        nextSceneId: 'M00_S04',
      ),
      Scene(
        id: 'M00_S03b',
        backgroundAssetId: 'BG_LivingRoom_Cozy',
        characterAssetIds: [],
        narratorText:
            'You do a quick search and find articles from health organizations debunking the claim. You saved your family from a dangerous rumor.',
        statChanges: const StatChanges(
          communityTrust: 10,
          milScore: 10,
          personalIntegrity: 5,
        ),
        nextSceneId: 'M00_S04',
      ),
      Scene(
        id: 'M00_S04',
        backgroundAssetId: 'BG_LivingRoom_Cozy',
        characterAssetIds: ['CHAR_Mentor_Wise'],
        narratorText:
            '"The challenge you just faced is something we all see every day. The skill you used to navigate it... that\'s called Media and Information Literacy (MIL)."',
        nextSceneId: 'M00_S05',
      ),
      Scene(
        id: 'M00_S05',
        backgroundAssetId: 'BG_LivingRoom_Cozy',
        characterAssetIds: ['CHAR_Mentor_Wise'],
        narratorText:
            '"MIL is your shield and your toolkit. It helps you Access, Evaluate, and Create information wisely. It\'s how we protect ourselves and our communities."',
        nextSceneId: 'M00_S06',
      ),
      Scene(
        id: 'M00_S06',
        backgroundAssetId: 'BG_LivingRoom_Cozy',
        characterAssetIds: ['CHAR_Mentor_Wise'],
        narratorText:
            '"You have the potential to be an Information Architect. Ready to begin your journey?"',
        choices: [
          Choice(
            id: 'M00_C04',
            text: 'I\'m Ready!',
            emoji: '🚀',
            nextSceneId: 'M00_END',
            statChanges: const StatChanges(),
          ),
        ],
      ),
      Scene(
        id: 'M00_END',
        backgroundAssetId: 'BG_LivingRoom_Cozy',
        characterAssetIds: ['CHAR_Mentor_Wise'],
        narratorText:
            'Welcome to your journey as an Information Architect. Your first real mission awaits...',
        isEnding: true,
      ),
    ],
    nextMissionId: 'M01',
  );

  /// Mission 1 (M01: The Tomato Scare)
  static final Mission _tomatoScareMission = Mission(
    id: 'M01',
    title: 'The Tomato Scare',
    milFocus: 'Evaluation & Verification',
    unlockRequirement: 'Complete M00',
    setting: 'Ghanaian Market',
    initialTrust: 90,
    characters: ['CHAR_MarketWoman', 'CHAR_YoungMan'],
    scenes: [
      Scene(
        id: 'M01_S01',
        backgroundAssetId: 'BG_Market_Vibrant',
        characterAssetIds: [],
        narratorText:
            'The Makola market is the heart of the community. But today, a strange buzz is in the air.',
        nextSceneId: 'M01_S02',
      ),
      Scene(
        id: 'M01_S02',
        backgroundAssetId: 'BG_Market_Tense',
        characterAssetIds: [
          'CHAR_MarketWoman_Neutral',
          'CHAR_YoungMan_Worried'
        ],
        narratorText:
            'You overhear them: "The tomatoes... they\'re poisoned! By outsiders! Don\'t buy them!" Panic starts to ripple through the stalls.',
        choices: [
          Choice(
            id: 'M01_C01',
            text: 'Investigate & Verify',
            emoji: '🔍',
            nextSceneId: 'M01_S04a',
            statChanges: const StatChanges(
              communityTrust: 10,
              milScore: 15,
              personalIntegrity: 5,
            ),
            isCorrectChoice: true,
          ),
          Choice(
            id: 'M01_C02',
            text: 'Share the Warning',
            emoji: '📢',
            nextSceneId: 'M01_S04b',
            statChanges: const StatChanges(
              communityTrust: -30,
              milScore: 5,
              personalIntegrity: -10,
            ),
          ),
          Choice(
            id: 'M01_C03',
            text: 'Ignore It',
            emoji: '🤷',
            nextSceneId: 'M01_S04c',
            statChanges: const StatChanges(
              milScore: 2,
            ),
          ),
        ],
      ),
      Scene(
        id: 'M01_S04a',
        backgroundAssetId: 'BG_Market_Vibrant',
        characterAssetIds: [
          'CHAR_MarketWoman_Cheerful',
          'CHAR_YoungMan_Curious'
        ],
        narratorText:
            'You check trusted local news. The broadcast confirms: \'The tomato rumor is FALSE.\' Trust is restored! Your verification saved the market.',
        milLesson:
            'That was EVALUATION. A core MIL skill! You checked the source before acting.',
        statChanges: const StatChanges(
          communityTrust: 10,
          milScore: 15,
          personalIntegrity: 5,
        ),
        artifactUnlocked: 'ARTIFACT_TruthShield',
        isEnding: true,
      ),
      Scene(
        id: 'M01_S04b',
        backgroundAssetId: 'BG_Market_Tense',
        characterAssetIds: [
          'CHAR_MarketWoman_Distraught',
          'CHAR_YoungMan_Worried'
        ],
        narratorText:
            'You spread the warning. The market empties as panic takes over. Vendors lose their income, and a false rumor causes real harm.',
        milLesson:
            'Without VERIFICATION, even good intentions can spread damage. MIL protects communities from this.',
        statChanges: const StatChanges(
          communityTrust: -30,
          milScore: 5,
          personalIntegrity: -10,
        ),
        isEnding: true,
      ),
      Scene(
        id: 'M01_S04c',
        backgroundAssetId: 'BG_Market_Tense',
        characterAssetIds: ['CHAR_MarketWoman_Worried'],
        narratorText:
            'You ignore the situation. The panic continues to spread without your intervention.',
        statChanges: const StatChanges(
          communityTrust: -10,
          milScore: 2,
        ),
        isEnding: true,
      ),
    ],
    nextMissionId: 'M02',
  );

  /// Mission 2 (M02: The Doctored Photo)
  static final Mission _doctoredPhotoMission = Mission(
    id: 'M02',
    title: 'The Doctored Photo',
    milFocus: 'Digital Citizenship & Source Analysis',
    unlockRequirement: 'Complete M01',
    setting: 'University Social Media',
    initialTrust: 75,
    characters: ['CHAR_ProfessorAnya'],
    scenes: [
      Scene(
        id: 'M02_S01',
        backgroundAssetId: 'BG_University_Social',
        characterAssetIds: [],
        narratorText:
            'A photo is going viral in your university\'s student group. It appears to show Professor Anya, a respected historian, at a radical political rally from last night.',
        nextSceneId: 'M02_S02',
      ),
      Scene(
        id: 'M02_S02',
        backgroundAssetId: 'BG_University_Social',
        characterAssetIds: [],
        narratorText:
            'The caption reads: "Can\'t believe she\'s teaching our youth!" The comments are turning nasty. The university is "investigating." Her reputation is on the line.',
        choices: [
          Choice(
            id: 'M02_C01',
            text: 'Reverse Image Search',
            emoji: '🖼️',
            nextSceneId: 'M02_S04a',
            statChanges: const StatChanges(
              communityTrust: 20,
              milScore: 20,
              personalIntegrity: 10,
            ),
            isCorrectChoice: true,
          ),
          Choice(
            id: 'M02_C02',
            text: 'Share with an Angry Comment',
            emoji: '😡',
            nextSceneId: 'M02_S04b',
            statChanges: const StatChanges(
              communityTrust: -25,
              milScore: 5,
              personalIntegrity: -10,
            ),
          ),
          Choice(
            id: 'M02_C03',
            text: 'Report Post as Misinformation',
            emoji: '🚩',
            nextSceneId: 'M02_S04c',
            statChanges: const StatChanges(
              communityTrust: 5,
              milScore: 10,
              personalIntegrity: 5,
            ),
          ),
        ],
      ),
      Scene(
        id: 'M02_S04a',
        backgroundAssetId: 'BG_University_Social',
        characterAssetIds: [],
        narratorText:
            'You find the original photo from last year\'s charity event. Someone digitally inserted her into the rally photo. You post the evidence.',
        milLesson:
            'That was SOURCE ANALYSIS. You didn\'t just consume the image; you investigated its origin. That\'s advanced MIL.',
        statChanges: const StatChanges(
          communityTrust: 20,
          milScore: 20,
          personalIntegrity: 10,
        ),
        artifactUnlocked: 'ARTIFACT_DeepfakeKit',
        isEnding: true,
      ),
      Scene(
        id: 'M02_S04b',
        backgroundAssetId: 'BG_University_Social',
        characterAssetIds: ['CHAR_ProfessorAnya_Sad'],
        narratorText:
            'Your share adds fuel to the fire. The online mob grows, and the university suspends her before the truth can come out. A reputation is unfairly damaged.',
        milLesson:
            'Digital citizenship means pausing before participating in an online mob. RESPONSIBILITY is a key part of MIL.',
        statChanges: const StatChanges(
          communityTrust: -25,
          milScore: 5,
          personalIntegrity: -10,
        ),
        isEnding: true,
      ),
      Scene(
        id: 'M02_S04c',
        backgroundAssetId: 'BG_University_Social',
        characterAssetIds: [],
        narratorText:
            'You report the post as misinformation. The platform removes it, preventing further spread of the false information.',
        milLesson:
            'Reporting harmful content is an important part of digital citizenship and MIL.',
        statChanges: const StatChanges(
          communityTrust: 5,
          milScore: 10,
          personalIntegrity: 5,
        ),
        isEnding: true,
      ),
    ],
    nextMissionId: 'M03',
  );

  /// Mission 3 (M03: The Clickbait Cure)
  static final Mission _clickbaitCureMission = Mission(
    id: 'M03',
    title: 'The Clickbait Cure',
    milFocus: 'Recognizing Emotional Manipulation & Bias',
    unlockRequirement: 'Complete M02',
    setting: 'Health Blog',
    initialTrust: 60,
    characters: [],
    scenes: [
      Scene(
        id: 'M03_S01',
        backgroundAssetId: 'BG_Blog_Flashy',
        characterAssetIds: [],
        narratorText:
            'While searching for health tips, you land on a popular blog. The headline is grabbing everyone\'s attention.',
        nextSceneId: 'M03_S02',
      ),
      Scene(
        id: 'M03_S02',
        backgroundAssetId: 'BG_Blog_Flashy',
        characterAssetIds: [],
        narratorText:
            'The headline is huge, with lots of emojis: "😭 My Mom Almost Died... But This ONE ✨Miracle✨ Fruit CURED Her! Doctors Don\'t Want You To Know This!"',
        nextSceneId: 'M03_S03',
      ),
      Scene(
        id: 'M03_S03',
        backgroundAssetId: 'BG_Blog_Flashy',
        characterAssetIds: [],
        narratorText:
            'The story is emotional and full of personal anecdotes, but lacks scientific sources. It\'s designed to make you feel hope and distrust doctors.',
        choices: [
          Choice(
            id: 'M03_C01',
            text: 'Read Critically for Bias',
            emoji: '🧐',
            nextSceneId: 'M03_S04a',
            statChanges: const StatChanges(
              communityTrust: 15,
              milScore: 25,
              personalIntegrity: 10,
            ),
            isCorrectChoice: true,
          ),
          Choice(
            id: 'M03_C02',
            text: 'Share the Hopeful Story',
            emoji: '💖',
            nextSceneId: 'M03_S04b',
            statChanges: const StatChanges(
              communityTrust: -20,
              milScore: 5,
              personalIntegrity: -15,
            ),
          ),
          Choice(
            id: 'M03_C03',
            text: 'Click the Link to Buy',
            emoji: '💰',
            nextSceneId: 'M03_S04c',
            statChanges: const StatChanges(
              communityTrust: -15,
              milScore: 2,
              personalIntegrity: -20,
            ),
          ),
        ],
      ),
      Scene(
        id: 'M03_S04a',
        backgroundAssetId: 'BG_Blog_Flashy',
        characterAssetIds: [],
        narratorText:
            'You notice the tricks: strong emotional language, no links to studies, and a product for sale. This isn\'t health advice; it\'s a biased advertisement preying on people\'s hopes.',
        milLesson:
            'That was BIAS DETECTION. You recognized when content is designed to manipulate your emotions, not inform you. This is a crucial MIL defense.',
        statChanges: const StatChanges(
          communityTrust: 15,
          milScore: 25,
          personalIntegrity: 10,
        ),
        artifactUnlocked: 'ARTIFACT_EmotionalShield',
        isEnding: true,
      ),
      Scene(
        id: 'M03_S04b',
        backgroundAssetId: 'BG_Blog_Flashy',
        characterAssetIds: [],
        narratorText:
            'Your share spreads the hopeful, but misleading, article. Some people might delay real medical treatment based on it, putting their health at risk.',
        milLesson:
            'Sharing without critical thought can have serious consequences, especially with health. RESPONSIBLE CREATION and sharing is what MIL teaches.',
        statChanges: const StatChanges(
          communityTrust: -20,
          milScore: 5,
          personalIntegrity: -15,
        ),
        isEnding: true,
      ),
      Scene(
        id: 'M03_S04c',
        backgroundAssetId: 'BG_Blog_Flashy',
        characterAssetIds: [],
        narratorText:
            'You click the link and purchase the product. The advertisement successfully manipulated you into spending money on unproven health claims.',
        milLesson:
            'Clickbait and biased advertising often leads to poor decisions. Critical thinking before clicking or buying is essential.',
        statChanges: const StatChanges(
          communityTrust: -15,
          milScore: 2,
          personalIntegrity: -20,
        ),
        isEnding: true,
      ),
    ],
  );

  /// All available artifacts
  static final List<Artifact> _allArtifacts = [
    Artifact(
      id: 'ARTIFACT_TruthShield',
      title: 'Truth Shield: 3 Steps to Verify Info',
      description:
          'Learn the three essential steps to verify any piece of information: 1) Check the source credibility, 2) Look for evidence and corroboration, 3) Consider bias and context.',
      type: 'infographic',
      assetId: 'ARTIFACT_TruthShield',
      unlockMissionId: 'M01',
      category: 'verification',
    ),
    Artifact(
      id: 'ARTIFACT_DeepfakeKit',
      title: 'Deepfake Detective Kit',
      description:
          'A comprehensive checklist for detecting deepfakes and manipulated images/videos, including lighting inconsistencies, unnatural movements, and source verification techniques.',
      type: 'checklist',
      assetId: 'ARTIFACT_DeepfakeKit',
      unlockMissionId: 'M02',
      category: 'verification',
    ),
    Artifact(
      id: 'ARTIFACT_EmotionalShield',
      title: 'Emotional Shield Guide',
      description:
          'Learn to identify clickbait, emotional manipulation tactics, and biased advertising. Includes practical examples and resistance strategies.',
      type: 'infographic',
      assetId: 'ARTIFACT_EmotionalShield',
      unlockMissionId: 'M03',
      category: 'manipulation',
    ),
    Artifact(
      id: 'ARTIFACT_HarmonyMessage',
      title: 'Community Harmony Message',
      description:
          'Pre-written messages and templates for sharing accurate information responsibly within your community, promoting trust and understanding.',
      type: 'template',
      assetId: 'ARTIFACT_HarmonyMessage',
      unlockMissionId: 'M00',
      category: 'harmony',
    ),
    Artifact(
      id: 'ARTIFACT_SourceSorter',
      title: 'The Source Sorter',
      description:
          'A visual flowchart to help you quickly assess the credibility and reliability of any information source, from news outlets to social media posts.',
      type: 'flowchart',
      assetId: 'ARTIFACT_SourceSorter',
      unlockMissionId: 'M02',
      category: 'credibility',
    ),
  ];
}
