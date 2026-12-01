import 'dart:async';

import 'package:flutter/material.dart';

import '../data/app_database.dart';
import '../models/models.dart';
import '../theme.dart';
import 'result_screen.dart';

enum _AnswerState { unanswered, correct, wrong }

/// MODE LATIHAN: pilih jawaban → langsung koreksi + tampil pembahasan.
class PracticeScreen extends StatefulWidget {
  final QuizSession session;

  const PracticeScreen({super.key, required this.session});

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  late final QuizSession _session;
  int _index = 0;
  int? _selected;
  _AnswerState _state = _AnswerState.unanswered;
  final Map<int, int> _answers = {};
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _session = widget.session;
  }

  Question get _current => _session.questions[_index];

  Future<void> _answer(int optionIndex) async {
    if (_state != _AnswerState.unanswered || _submitting) return;
    setState(() {
      _selected = optionIndex;
      _state = _current.isCorrect(optionIndex)
          ? _AnswerState.correct
          : _AnswerState.wrong;
    });
    _answers[_current.id!] = optionIndex;

    await AppDatabase.instance.saveAttempt(
      questionId: _current.id!,
      category: _current.category,
      selectedIndex: optionIndex,
      isCorrect: _current.isCorrect(optionIndex),
    );
  }

  Future<void> _next() async {
    if (_index >= _session.total - 1) {
      await _finish();
      return;
    }
    setState(() {
      _index++;
      _selected = null;
      _state = _AnswerState.unanswered;
    });
  }

  Future<void> _finish() async {
    setState(() => _submitting = true);
    final db = AppDatabase.instance;
    var correct = 0;
    var wrong = 0;
    for (final q in _session.questions) {
      final a = _answers[q.id!];
      if (a == null) continue;
      if (q.isCorrect(a)) {
        correct++;
      } else {
        wrong++;
      }
    }

    final category = _session.questions.first.category;
    final result = QuizResult(
      category: category,
      mode: 'latihan',
      total: _session.total,
      correct: correct,
      wrong: wrong,
      skipped: _session.total - correct - wrong,
      elapsed: DateTime.now().difference(_session.startedAt),
      answers: Map.of(_answers),
    );
    await db.saveSession(result);

    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => ResultScreen(
          result: result,
          questions: _session.questions,
          answerMap: Map.of(_answers),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final question = _current;

    return Scaffold(
      appBar: AppBar(
        title: Text('Latihan ${question.category}'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(6),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 6),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: LinearProgressIndicator(
                value: (_index + 1) / _session.total,
                minHeight: 5,
                backgroundColor: const Color(0xFFE6EAF2),
                valueColor: AlwaysStoppedAnimation(
                  AppTheme.categoryColor(question.category),
                ),
              ),
            ),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Row(
            children: [
              _badge('Soal ${_index + 1}/${_session.total}'),
              const SizedBox(width: 8),
              _badge(AppTheme.difficultyLabel(question.difficulty),
                  color: AppTheme.difficultyColor(question.difficulty)),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                question.question,
                style: const TextStyle(
                  fontSize: 16.5,
                  height: 1.5,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF12203A),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          for (var i = 0; i < question.options.length; i++) ...[
            _optionTile(i, question),
            const SizedBox(height: 10),
          ],
          if (_state != _AnswerState.unanswered) ...[
            const SizedBox(height: 8),
            _explanationBox(question),
            const SizedBox(height: 16),
          ],
        ],
      ),
      bottomNavigationBar: _state == _AnswerState.unanswered
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                child: FilledButton(
                  onPressed: _submitting ? null : _next,
                  child: Text(
                    _index >= _session.total - 1 ? 'Lihat Hasil' : 'Selanjutnya',
                  ),
                ),
              ),
            ),
    );
  }

  Widget _optionTile(int i, Question question) {
    final isSelected = _selected == i;
    final isAnswer = i == question.answerIndex;
    final showCorrection = _state != _AnswerState.unanswered;

    Color? border;
    Color? bg;
    if (showCorrection && isAnswer) {
      border = AppTheme.success;
      bg = AppTheme.success.withValues(alpha: 0.06);
    } else if (showCorrection && isSelected && !isAnswer) {
      border = AppTheme.danger;
      bg = AppTheme.danger.withValues(alpha: 0.06);
    } else if (isSelected) {
      border = AppTheme.primary;
      bg = AppTheme.primary.withValues(alpha: 0.05);
    }

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: showCorrection ? null : () => _answer(i),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: bg ?? Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: border ?? const Color(0xFFE6EAF2),
            width: border == null ? 1 : 1.6,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 26,
              height: 26,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: showCorrection && isAnswer
                    ? AppTheme.success
                    : showCorrection && isSelected
                        ? AppTheme.danger
                        : const Color(0xFFF0F2F7),
              ),
              child: showCorrection && (isAnswer || isSelected)
                  ? Icon(
                      isAnswer ? Icons.check : Icons.close,
                      size: 16,
                      color: Colors.white,
                    )
                  : Text(
                      String.fromCharCode(65 + i),
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF66708C),
                      ),
                    ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                question.options[i],
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.4,
                  color: Color(0xFF1A2B4A),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _explanationBox(Question question) {
    final isCorrect = _state == _AnswerState.correct;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: (isCorrect ? AppTheme.success : AppTheme.danger)
            .withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: (isCorrect ? AppTheme.success : AppTheme.danger)
              .withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isCorrect ? Icons.check_circle : Icons.cancel,
                size: 18,
                color: isCorrect ? AppTheme.success : AppTheme.danger,
              ),
              const SizedBox(width: 8),
              Text(
                isCorrect ? 'Jawaban Benar!' : 'Jawaban Kurang Tepat',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: isCorrect ? AppTheme.success : AppTheme.danger,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Pembahasan',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Color(0xFF66708C),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            question.explanation,
            style: const TextStyle(
              fontSize: 14,
              height: 1.5,
              color: Color(0xFF34405C),
            ),
          ),
        ],
      ),
    );
  }

  Widget _badge(String text, {Color color = const Color(0xFF2C63B8)}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}

/// MODE UJIAN: pilih jawaban, kumpulkan semua, baru skor di akhir.
class ExamScreen extends StatefulWidget {
  final QuizSession session;

  const ExamScreen({super.key, required this.session});

  @override
  State<ExamScreen> createState() => _ExamScreenState();
}

class _ExamScreenState extends State<ExamScreen> {
  late final QuizSession _session;
  final Map<int, int> _answers = {};
  int _index = 0;
  int _remainingSeconds = 10 * 60;
  Timer? _timer;
  bool _confirming = false;

  @override
  void initState() {
    super.initState();
    _session = widget.session;
    _remainingSeconds = _session.questions.length * 60;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_remainingSeconds <= 0) {
        t.cancel();
        _submit(auto: true);
        return;
      }
      if (mounted) setState(() => _remainingSeconds--);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _timeLabel {
    final m = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final s = (_remainingSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  Future<void> _submit({bool auto = false}) async {
    _timer?.cancel();
    final db = AppDatabase.instance;
    var correct = 0;
    var wrong = 0;

    for (final q in _session.questions) {
      final a = _answers[q.id];
      if (a == null) continue;
      if (q.isCorrect(a)) {
        correct++;
      } else {
        wrong++;
      }
      await db.saveAttempt(
        questionId: q.id!,
        category: q.category,
        selectedIndex: a,
        isCorrect: q.isCorrect(a),
      );
    }

    final category = _session.questions.first.category;
    final result = QuizResult(
      category: category,
      mode: 'ujian',
      total: _session.total,
      correct: correct,
      wrong: wrong,
      skipped: _session.total - correct - wrong,
      elapsed: DateTime.now().difference(_session.startedAt),
      answers: Map.of(_answers),
    );
    await db.saveSession(result);

    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => ResultScreen(
          result: result,
          questions: _session.questions,
          answerMap: Map.of(_answers),
        ),
      ),
    );
    if (auto) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Waktu habis — jawaban disubmit otomatis')),
      );
    }
  }

  void _confirmSubmit() {
    setState(() => _confirming = true);
  }

  @override
  Widget build(BuildContext context) {
    final question = _session.questions[_index];
    final answered = _answers.length;
    final lowTime = _remainingSeconds <= 60;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        _confirmSubmit();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text('Ujian ${question.category}'),
          leading: IconButton(
            icon: const Icon(Icons.close),
            onPressed: _confirmSubmit,
          ),
          actions: [
            Container(
              margin: const EdgeInsets.only(right: 20, top: 10, bottom: 10),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: lowTime
                    ? AppTheme.danger.withValues(alpha: 0.1)
                    : AppTheme.primary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.timer_outlined,
                    size: 16,
                    color: lowTime ? AppTheme.danger : AppTheme.primary,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    _timeLabel,
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: lowTime ? AppTheme.danger : AppTheme.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 4),
              child: Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(3),
                      child: LinearProgressIndicator(
                        value: (_index + 1) / _session.total,
                        minHeight: 5,
                        backgroundColor: const Color(0xFFE6EAF2),
                        valueColor: AlwaysStoppedAnimation(
                          AppTheme.categoryColor(question.category),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '${_index + 1}/${_session.total}',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF66708C),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(
                        question.question,
                        style: const TextStyle(
                          fontSize: 16.5,
                          height: 1.5,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF12203A),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  for (var i = 0; i < question.options.length; i++) ...[
                    _examOption(i, question),
                    const SizedBox(height: 10),
                  ],
                ],
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _index > 0
                            ? () => setState(() => _index--)
                            : null,
                        icon: const Icon(Icons.arrow_back, size: 18),
                        label: const Text('Sebelumnya'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _index < _session.total - 1
                          ? FilledButton.icon(
                              onPressed: () => setState(() => _index++),
                              icon: const Icon(Icons.arrow_forward, size: 18),
                              label: const Text('Berikutnya'),
                            )
                          : FilledButton(
                              onPressed: _confirmSubmit,
                              child: Text('Selesai ($answered/${_session.total})'),
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: _confirming ? _confirmSheet(question.category) : null,
      ),
    );
  }

  Widget _examOption(int i, Question question) {
    final selected = _answers[question.id] == i;

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => setState(() {
        if (selected) {
          _answers.remove(question.id);
        } else {
          _answers[question.id!] = i;
        }
      }),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected
              ? AppTheme.primary.withValues(alpha: 0.06)
              : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color:
                selected ? AppTheme.primary : const Color(0xFFE6EAF2),
            width: selected ? 1.6 : 1,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 26,
              height: 26,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected
                    ? AppTheme.primary
                    : const Color(0xFFF0F2F7),
              ),
              child: Text(
                String.fromCharCode(65 + i),
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: selected ? Colors.white : const Color(0xFF66708C),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                question.options[i],
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.4,
                  color: Color(0xFF1A2B4A),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _confirmSheet(String category) {
    final answered = _answers.length;
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Kumpulkan jawaban?',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Text(
              'Sudah dijawab $answered dari ${_session.total} soal. '
              'Sisa soal akan dihitung salah.',
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF66708C),
              ),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () => _submit(),
              child: const Text('Ya, Kumpulkan Sekarang'),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () => setState(() => _confirming = false),
              child: const Text('Lanjut Mengerjakan'),
            ),
          ],
        ),
      ),
    );
  }
}
