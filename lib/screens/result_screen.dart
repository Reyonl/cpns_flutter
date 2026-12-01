import 'package:flutter/material.dart';

import '../models/models.dart';
import '../theme.dart';
import 'home_screen.dart';

/// Layar hasil akhir + daftar pembahasan semua soal.
class ResultScreen extends StatelessWidget {
  final QuizResult result;
  final List<Question> questions;
  final Map<int, int> answerMap; // questionId -> selectedIndex

  const ResultScreen({
    super.key,
    required this.result,
    required this.questions,
    required this.answerMap,
  });

  @override
  Widget build(BuildContext context) {
    final score = result.score.round();
    final passed = result.passed;
    final passColor = passed ? AppTheme.success : AppTheme.danger;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Hasil Kuis'),
        automaticallyImplyLeading: false,
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => const HomeScreen()),
              (route) => false,
            ),
            child: const Text('Selesai'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Text(
                    result.verdict,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: passColor,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '$score',
                    style: TextStyle(
                      fontSize: 56,
                      fontWeight: FontWeight.w800,
                      color: passColor,
                      height: 1,
                    ),
                  ),
                  const Text(
                    'dari 100',
                    style: TextStyle(
                      fontSize: 13,
                      color: Color(0xFF66708C),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: passColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Passing grade ${result.passingScore.round()} — '
                      '${passed ? 'LOLOS' : 'BELUM LOLOS'}',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: passColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _box('Benar', '${result.correct}', AppTheme.success),
              const SizedBox(width: 10),
              _box('Salah', '${result.wrong}', AppTheme.danger),
              const SizedBox(width: 10),
              _box('Lewat', '${result.skipped}', const Color(0xFF98A2B8)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _box(
                'Waktu',
                _formatDuration(result.elapsed),
                AppTheme.primary,
              ),
              const SizedBox(width: 10),
              _box(
                'Mode',
                result.mode == 'ujian' ? 'Ujian' : 'Latihan',
                AppTheme.accent,
              ),
              const SizedBox(width: 10),
              _box(
                'Kategori',
                result.category,
                AppTheme.categoryColor(result.category),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Pembahasan Soal',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF12203A),
                ),
          ),
          const SizedBox(height: 12),
          for (var i = 0; i < questions.length; i++) ...[
            _questionReview(i, questions[i]),
            const SizedBox(height: 12),
          ],
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: () => Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => const HomeScreen()),
              (route) => false,
            ),
            icon: const Icon(Icons.home_outlined),
            label: const Text('Kembali ke Beranda'),
          ),
        ],
      ),
    );
  }

  Widget _box(String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.07),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withValues(alpha: 0.2)),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF66708C),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _questionReview(int i, Question q) {
    final selected = answerMap[q.id];
    final correct = selected != null && q.isCorrect(selected);
    final statusColor = correct ? AppTheme.success : AppTheme.danger;
    final statusLabel = correct ? 'BENAR' : 'SALAH';
    if (selected == null) {
      return _reviewCard(
        q,
        index: i + 1,
        color: const Color(0xFF98A2B8),
        label: 'TIDAK DIJAWAB',
        selectedText: null,
        answerText: q.options[q.answerIndex],
      );
    }
    return _reviewCard(
      q,
      index: i + 1,
      color: statusColor,
      label: statusLabel,
      selectedText: q.options[selected],
      answerText: q.options[q.answerIndex],
    );
  }

  Widget _reviewCard(
    Question q, {
    required int index,
    required Color color,
    required String label,
    required String? selectedText,
    required String answerText,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '$index. ${q.question}',
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                      height: 1.4,
                      color: Color(0xFF12203A),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w800,
                      color: color,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (selectedText != null && selectedText != answerText) ...[
              _answerRow('Jawaban Anda', selectedText, AppTheme.danger),
              const SizedBox(height: 6),
            ],
            _answerRow(
              'Jawaban Benar',
              answerText,
              AppTheme.success,
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF4F6FB),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Pembahasan',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF66708C),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    q.explanation,
                    style: const TextStyle(
                      fontSize: 13.5,
                      height: 1.5,
                      color: Color(0xFF34405C),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _answerRow(String caption, String text, Color color) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.circle, size: 7, color: color),
        const SizedBox(width: 8),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: const TextStyle(
                fontSize: 13.5,
                height: 1.4,
                color: Color(0xFF34405C),
              ),
              children: [
                TextSpan(
                  text: '$caption: ',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                ),
                TextSpan(text: text),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _formatDuration(Duration d) {
    final m = d.inMinutes.toString().padLeft(2, '0');
    final s = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }
}
