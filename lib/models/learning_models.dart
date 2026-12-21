enum CourseLang { english, japanese }

extension CourseLangExt on CourseLang {
  String get labelAr => this == CourseLang.english ? 'الإنجليزية' : 'اليابانية';
  String get shortLabel => this == CourseLang.english ? 'EN' : 'JP';
  String get ttsLocale => this == CourseLang.english ? 'en-US' : 'ja-JP';
}

enum LevelCode { n5, n4, n3, n2, n1 }

extension LevelCodeExt on LevelCode {
  String get code => name.toUpperCase();

  String get titleAr {
    switch (this) {
      case LevelCode.n5:
        return 'N5 — مبتدئ من الصفر';
      case LevelCode.n4:
        return 'N4 — أساسي';
      case LevelCode.n3:
        return 'N3 — متوسط';
      case LevelCode.n2:
        return 'N2 — فوق المتوسط';
      case LevelCode.n1:
        return 'N1 — متقدم واحترافي';
    }
  }

  String get cefrHint {
    switch (this) {
      case LevelCode.n5:
        return 'A1';
      case LevelCode.n4:
        return 'A2';
      case LevelCode.n3:
        return 'B1';
      case LevelCode.n2:
        return 'B2';
      case LevelCode.n1:
        return 'C1–C2';
    }
  }
}

class ExampleSentence {
  final String text;
  final String reading;
  final String translationAr;

  const ExampleSentence({
    required this.text,
    required this.reading,
    required this.translationAr,
  });
}

class VocabItem {
  final String id;
  final CourseLang lang;
  final LevelCode level;
  final String term;
  final String reading;
  final String meaningAr;
  final String category;
  final String example;
  final String exampleReading;
  final String exampleAr;

  const VocabItem({
    required this.id,
    required this.lang,
    required this.level,
    required this.term,
    required this.reading,
    required this.meaningAr,
    required this.category,
    required this.example,
    required this.exampleReading,
    required this.exampleAr,
  });
}

class GrammarRule {
  final String id;
  final CourseLang lang;
  final LevelCode level;
  final String title;
  final String formula;
  final String explanationAr;
  final List<ExampleSentence> examples;

  const GrammarRule({
    required this.id,
    required this.lang,
    required this.level,
    required this.title,
    required this.formula,
    required this.explanationAr,
    required this.examples,
  });
}

class KanaChar {
  final String symbol;
  final String romaji;
  final String arabicSound;
  final String row;
  final String type; // 'hiragana' or 'katakana'

  const KanaChar({
    required this.symbol,
    required this.romaji,
    required this.arabicSound,
    required this.row,
    required this.type,
  });
}

class KanjiItem {
  final String id;
  final String char;
  final LevelCode level;
  final String meaningAr;
  final String onyomi;
  final String kunyomi;
  final String romaji;
  final String exampleWord;
  final String exampleReading;
  final String exampleAr;

  const KanjiItem({
    required this.id,
    required this.char,
    required this.level,
    required this.meaningAr,
    required this.onyomi,
    required this.kunyomi,
    required this.romaji,
    required this.exampleWord,
    required this.exampleReading,
    required this.exampleAr,
  });
}

class EnglishLetter {
  final String upper;
  final String lower;
  final String nameAr;
  final String soundAr;
  final String exampleWord;
  final String exampleAr;

  const EnglishLetter({
    required this.upper,
    required this.lower,
    required this.nameAr,
    required this.soundAr,
    required this.exampleWord,
    required this.exampleAr,
  });
}

class ReadingPassage {
  final String id;
  final CourseLang lang;
  final LevelCode level;
  final String title;
  final String content;
  final String reading;
  final String translationAr;
  final String questionAr;
  final List<String> options;
  final int correctIndex;

  const ReadingPassage({
    required this.id,
    required this.lang,
    required this.level,
    required this.title,
    required this.content,
    required this.reading,
    required this.translationAr,
    required this.questionAr,
    required this.options,
    required this.correctIndex,
  });
}

class SentenceExercise {
  final String id;
  final CourseLang lang;
  final LevelCode level;
  final String promptAr;
  final List<String> answerTokens;
  final List<String> extraTokens;
  final String readingHint;

  const SentenceExercise({
    required this.id,
    required this.lang,
    required this.level,
    required this.promptAr,
    required this.answerTokens,
    this.extraTokens = const [],
    required this.readingHint,
  });
}

class QuizQuestion {
  final String id;
  final String prompt;
  final String? subtitle;
  final List<String> options;
  final int correctIndex;
  final String explanationAr;
  final String? speakText;

  const QuizQuestion({
    required this.id,
    required this.prompt,
    this.subtitle,
    required this.options,
    required this.correctIndex,
    required this.explanationAr,
    this.speakText,
  });
}
