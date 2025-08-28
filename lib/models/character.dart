/// Character model for TruthForge characters
enum CharacterId {
  mentor,
  auntie,
  marketWoman,
  youngMan,
  professorAnya,
}

class GameCharacter {
  final CharacterId id;
  final String name;
  final String role;
  final String personality;
  final String visualCue;
  final int age;
  final String skinTone;
  final String dialogueStyle;

  const GameCharacter({
    required this.id,
    required this.name,
    required this.role,
    required this.personality,
    required this.visualCue,
    required this.age,
    required this.skinTone,
    required this.dialogueStyle,
  });

  /// Get asset ID for character's sprite
  String getAssetId(String emotion) {
    final baseId = id.name.toUpperCase();
    return 'CHAR_${baseId}_${emotion.toUpperCase()}';
  }

  /// Get default neutral sprite asset ID
  String get neutralAssetId => getAssetId('neutral');

  /// Get joyful sprite asset ID
  String get joyfulAssetId => getAssetId('joyful');

  /// Get worried sprite asset ID
  String get worriedAssetId => getAssetId('worried');

  /// Get cheerful sprite asset ID
  String get cheerfulAssetId => getAssetId('cheerful');

  /// Get distraught sprite asset ID
  String get distraughtAssetId => getAssetId('distraught');

  /// Get curious sprite asset ID
  String get curiousAssetId => getAssetId('curious');

  /// Get confident sprite asset ID
  String get confidentAssetId => getAssetId('confident');

  /// Get sad sprite asset ID
  String get sadAssetId => getAssetId('sad');

  /// Get wise sprite asset ID
  String get wiseAssetId => getAssetId('wise');

  /// Get display name
  String get displayName => name;

  /// Get short description
  String get shortDescription => '$name - $role';

  /// Check if character is mentor
  bool get isMentor => id == CharacterId.mentor;

  /// Check if character is auntie
  bool get isAuntie => id == CharacterId.auntie;

  /// Check if character is market woman
  bool get isMarketWoman => id == CharacterId.marketWoman;

  /// Check if character is young man
  bool get isYoungMan => id == CharacterId.youngMan;

  /// Check if character is professor
  bool get isProfessor => id == CharacterId.professorAnya;
}

/// Predefined characters from the character bible
class GameCharacters {
  static const mentor = GameCharacter(
    id: CharacterId.mentor,
    name: 'Sankofa',
    role: 'The player\'s guide to MIL (Media and Information Literacy)',
    personality:
        'Wise, calm, encouraging, speaks in clear analogies. Never gives the answer directly, but helps the player find it through thoughtful questions.',
    visualCue:
        'Wears glasses, has a gentle smile, often holds a book or tablet. Age: 50s, warm skin tone, short curly hair with hints of gray.',
    age: 55,
    skinTone: 'warm',
    dialogueStyle:
        '"Remember when you learned to ride a bicycle? You didn\'t just watch others—you practiced, fell, learned balance..."',
  );

  static const auntie = GameCharacter(
    id: CharacterId.auntie,
    name: 'Auntie Joyce',
    role: 'Represents a well-meaning but misinformed family member',
    personality:
        'Warm, caring, slightly naive, trusts information from friends over official sources. Quick to share "helpful" information.',
    visualCue:
        'Often seen with a phone in hand, avatar has a big, warm smile. Age: 60s, colorful headscarf, expressive hand gestures when speaking.',
    age: 62,
    skinTone: 'warm brown',
    dialogueStyle:
        '"Oh honey, I just read this amazing article from my friend! You HAVE to see this!"',
  );

  static const marketWoman = GameCharacter(
    id: CharacterId.marketWoman,
    name: 'Mama Kofi',
    role: 'Ghanaian market vendor, represents community wisdom',
    personality:
        'Practical, hardworking, community-focused, skeptical of outsiders but trusting of verified information.',
    visualCue:
        'Colorful traditional clothing, headscarf, confident posture. Often holding fresh produce or counting money.',
    age: 48,
    skinTone: 'rich brown',
    dialogueStyle:
        '"Child, in this market we check everything twice. Your grandmother taught me that."',
  );

  static const youngMan = GameCharacter(
    id: CharacterId.youngMan,
    name: 'Kofi Junior',
    role: 'Young community member, represents the next generation',
    personality:
        'Curious but impressionable, tech-savvy but sometimes gullible to viral content.',
    visualCue:
        'Casual modern clothing, phone always visible, youthful energy with occasional worried expressions.',
    age: 22,
    skinTone: 'medium brown',
    dialogueStyle:
        '"I saw this on TikTok, everyone was sharing it! Can\'t be wrong if everyone agrees, right?"',
  );

  static const professorAnya = GameCharacter(
    id: CharacterId.professorAnya,
    name: 'Professor Anya Mensah',
    role: 'Respected historian and educator',
    personality:
        'Intellectual, composed under pressure, passionate about truth and education.',
    visualCue:
        'Professional attire, thoughtful expression, often surrounded by books or academic setting.',
    age: 45,
    skinTone: 'deep brown',
    dialogueStyle:
        '"History teaches us that truth, like gold, must be carefully refined from the ore of information."',
  );

  /// Get all characters
  static List<GameCharacter> get all => [
        mentor,
        auntie,
        marketWoman,
        youngMan,
        professorAnya,
      ];

  /// Get character by ID
  static GameCharacter? getById(CharacterId id) {
    return all.firstWhere((character) => character.id == id);
  }

  /// Get character by string ID
  static GameCharacter? getByStringId(String id) {
    switch (id) {
      case 'CHAR_Mentor':
      case 'mentor':
        return mentor;
      case 'CHAR_Auntie':
      case 'auntie':
        return auntie;
      case 'CHAR_MarketWoman':
      case 'marketWoman':
        return marketWoman;
      case 'CHAR_YoungMan':
      case 'youngMan':
        return youngMan;
      case 'CHAR_ProfessorAnya':
      case 'professorAnya':
        return professorAnya;
      default:
        return null;
    }
  }
}
