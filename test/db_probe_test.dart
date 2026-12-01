import 'package:flutter_test/flutter_test.dart';
import 'package:cpns_flutter/data/app_database.dart';

void main() {
  test('database terbuka, seed terisi, dan query jalan', () async {
    final db = AppDatabase.instance;
    // In-memory: tidak mengunci file DB yang dipakai test lain.
    AppDatabase.pathOverride = ':memory:';
    final count = await db.countQuestions();
    // ignore: avoid_print
    print('PROBE total soal = $count');

    final questions = await db.fetchQuestions(category: 'TIU', limit: 3);
    // ignore: avoid_print
    print('PROBE TIU terambil = ${questions.length}');

    await db.saveAttempt(
      questionId: questions.first.id!,
      category: questions.first.category,
      selectedIndex: questions.first.answerIndex,
      isCorrect: true,
    );
    final stats = await db.stats();
    // ignore: avoid_print
    print('PROBE stats answered=${stats.answered} correct=${stats.correct}');
    expect(count, greaterThan(0));
  });
}
