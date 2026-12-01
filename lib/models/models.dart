// Model data untuk aplikasi CPNS Trainer.
import 'dart:convert';

class Question {
  final int? id;
  final String category; // TIU, TWK, TKP
  final String question;
  final List<String> options;
  final int answerIndex; // index jawaban benar (0-based)
  final String explanation;
  final String difficulty; // mudah, sedang, sulit

  const Question({
    this.id,
    required this.category,
    required this.question,
    required this.options,
    required this.answerIndex,
    required this.explanation,
    this.difficulty = 'sedang',
  });

  bool isCorrect(int selectedIndex) => selectedIndex == answerIndex;

  Map<String, dynamic> toMap() => {
        'category': category,
        'question': question,
        'options': jsonEncode(options),
        'answer_index': answerIndex,
        'explanation': explanation,
        'difficulty': difficulty,
      };

  factory Question.fromMap(Map<String, dynamic> map) => Question(
        id: map['id'] as int?,
        category: map['category'] as String,
        question: map['question'] as String,
        options: (jsonDecode(map['options'] as String) as List)
            .cast<String>(),
        answerIndex: map['answer_index'] as int,
        explanation: map['explanation'] as String,
        difficulty: (map['difficulty'] as String?) ?? 'sedang',
      );
}

/// Satu sesi latihan/ujian yang sedang berjalan.
class QuizSession {
  final List<Question> questions;
  final String mode; // 'latihan' | 'ujian'
  final Duration? timeLimit;
  final DateTime startedAt;

  QuizSession({
    required this.questions,
    required this.mode,
    this.timeLimit,
    DateTime? startedAt,
  }) : startedAt = startedAt ?? DateTime.now();

  int get total => questions.length;
}

/// Hasil akhir sesi kuis.
class QuizResult {
  final String category;
  final String mode;
  final int total;
  final int correct;
  final int wrong;
  final int skipped;
  final Duration elapsed;
  final Map<int, int> answers; // questionId -> selectedIndex

  const QuizResult({
    required this.category,
    required this.mode,
    required this.total,
    required this.correct,
    required this.wrong,
    required this.skipped,
    required this.elapsed,
    required this.answers,
  });

  double get score => total == 0 ? 0 : (correct / total) * 100;

  /// Lolos passing grade CPNS (73 untuk TWK & TIU, 80 untuk TKP).
  bool get passed {
    final passing = category == 'TKP' ? 80.0 : 73.0;
    return score >= passing;
  }

  String get verdict {
    if (score >= 90) return 'Sangat Bagus';
    if (score >= passingScore) return 'Lolos Passing Grade';
    if (score >= 60) return 'Perlu Sedikit Lagi';
    return 'Perlu Belajar Lagi';
  }

  double get passingScore => category == 'TKP' ? 80.0 : 73.0;
}

/// Statistik agregat untuk halaman home.
class Stats {
  final int answered;
  final int correct;
  final int totalQuestions;

  const Stats({
    required this.answered,
    required this.correct,
    required this.totalQuestions,
  });

  double get accuracy => answered == 0 ? 0 : (correct / answered) * 100;
}
