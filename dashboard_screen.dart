class Flashcard {
  final int? id;
  final String word;
  final String translation;
  final String language; // وەک: English, Spanish, Kurdish
  final String difficulty; // وەک: Easy, Medium, Hard
  bool isLearned;

  Flashcard({
    this.id,
    required this.word,
    required this.translation,
    required this.language,
    required this.difficulty,
    this.isLearned = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'word': word,
      'translation': translation,
      'language': language,
      'difficulty': difficulty,
      'isLearned': isLearned ? 1 : 0,
    };
  }

  factory Flashcard.fromMap(Map<String, dynamic> map) {
    return Flashcard(
      id: map['id'] as int?,
      word: map['word'] as String,
      translation: map['translation'] as String,
      language: map['language'] as String,
      difficulty: map['difficulty'] as String,
      isLearned: map['isLearned'] == 1,
    );
  }
}
