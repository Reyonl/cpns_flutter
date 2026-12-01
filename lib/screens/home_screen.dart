import 'package:flutter/material.dart';

import '../data/app_database.dart';
import '../models/models.dart';
import '../theme.dart';
import 'quiz_screen.dart';
import 'progress_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Stats? _stats;
  int _questionCount = 0;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final db = AppDatabase.instance;
    final stats = await db.stats();
    final count = await db.countQuestions();
    if (!mounted) return;
    setState(() {
      _stats = stats;
      _questionCount = count;
      _loading = false;
    });
  }

  Future<void> _startQuiz({
    required String category,
    required String mode,
    int? count,
  }) async {
    final db = AppDatabase.instance;
    final questions = await db.fetchQuestions(
      category: category == 'campuran' ? null : category,
      limit: count ?? 10,
    );
    if (questions.isEmpty || !mounted) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Bank soal masih kosong')),
        );
      }
      return;
    }

    final startedAt = DateTime.now();
    final session = QuizSession(
      questions: questions,
      mode: mode,
      startedAt: startedAt,
    );

    if (mode == 'latihan') {
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => PracticeScreen(session: session),
        ),
      );
    } else {
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => ExamScreen(session: session),
        ),
      );
    }
    if (mounted) _load();
  }

  Future<void> _showConfigSheet() async {
    final result = await showModalBottomSheet<_SheetResult>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => const _QuizConfigSheet(),
    );
    if (result == null || !mounted) return;

    if (result.resetProgress) {
      await AppDatabase.instance.resetProgress();
      if (mounted) _load();
      return;
    }

    await _startQuiz(
      category: result.category,
      mode: result.mode,
      count: result.count,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : RefreshIndicator(
                onRefresh: _load,
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
                  children: [
                    _header(),
                    const SizedBox(height: 20),
                    if (_stats != null) _statsCard(_stats!),
                    const SizedBox(height: 24),
                    _sectionTitle('Mulai Belajar'),
                    const SizedBox(height: 12),
                    _categoryCard('TIU'),
                    const SizedBox(height: 12),
                    _categoryCard('TWK'),
                    const SizedBox(height: 12),
                    _categoryCard('TKP'),
                    const SizedBox(height: 12),
                    _categoryCard('campuran'),
                    const SizedBox(height: 24),
                    _sectionTitle('Riwayat & Progres'),
                    const SizedBox(height: 12),
                    _menuCard(
                      icon: Icons.analytics_outlined,
                      title: 'Progres Belajar',
                      subtitle: 'Lihat akurasi per materi dan riwayat sesi',
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const ProgressScreen(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _header() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Halo, Pejuang CPNS 👋',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF12203A),
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                '$_questionCount soal siap dipelajari — semangat!',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: const Color(0xFF66708C),
                    ),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: _showConfigSheet,
          tooltip: 'Konfigurasi kuis',
          style: IconButton.styleFrom(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          icon: const Icon(Icons.tune),
        ),
      ],
    );
  }

  Widget _statsCard(Stats stats) {
    final accuracy = stats.accuracy.round();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: _statItem(
                value: '${stats.answered}',
                label: 'Soal Dikerjakan',
              ),
            ),
            _statDivider(),
            Expanded(
              child: _statItem(
                value: '$accuracy%',
                label: 'Akurasi',
                color: accuracy >= 73 ? AppTheme.success : AppTheme.accent,
              ),
            ),
            _statDivider(),
            Expanded(
              child: _statItem(
                value: '${stats.totalQuestions}',
                label: 'Total Bank Soal',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statItem({required String value, required String label, Color? color}) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: color ?? const Color(0xFF12203A),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF66708C),
          ),
        ),
      ],
    );
  }

  Widget _statDivider() => Container(
        width: 1,
        height: 40,
        color: const Color(0xFFE6EAF2),
      );

  Widget _sectionTitle(String title) => Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: const Color(0xFF12203A),
            ),
      );

  Widget _categoryCard(String category) {
    final isMix = category == 'campuran';
    final label = isMix ? 'Campuran' : category;
    final desc = isMix
        ? 'Gabungan TIU, TWK & TKP'
        : AppTheme.categoryName(category);
    final color = isMix ? AppTheme.primary : AppTheme.categoryColor(category);

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => _startQuiz(category: category, mode: 'latihan', count: 10),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  isMix ? Icons.all_inclusive : Icons.quiz_outlined,
                  color: color,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF12203A),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      desc,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF66708C),
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Color(0xFF98A2B8)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _menuCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppTheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: AppTheme.primary),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF12203A),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF66708C),
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Color(0xFF98A2B8)),
            ],
          ),
        ),
      ),
    );
  }
}

/// Hasil konfigurasi dari bottom sheet.
class _SheetResult {
  final String category;
  final String mode;
  final int count;
  final bool resetProgress;

  const _SheetResult({
    required this.category,
    required this.mode,
    required this.count,
    this.resetProgress = false,
  });
}

class _QuizConfigSheet extends StatefulWidget {
  const _QuizConfigSheet();

  @override
  State<_QuizConfigSheet> createState() => _QuizConfigSheetState();
}

class _QuizConfigSheetState extends State<_QuizConfigSheet> {
  String _category = 'TIU';
  String _mode = 'latihan';
  int _count = 10;

  static const _categories = [
    ('TIU', 'Tes Intelegensia Umum'),
    ('TWK', 'Tes Wawasan Kebangsaan'),
    ('TKP', 'Tes Karakteristik Pribadi'),
    ('campuran', 'Campuran'),
  ];
  static const _counts = [5, 10, 15, 20];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFE6EAF2),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Konfigurasi Kuis',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 20),
          _label('Kategori'),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final (value, name) in _categories)
                ChoiceChip(
                  label: Text(name.split(' ').first),
                  selected: _category == value,
                  onSelected: (_) => setState(() => _category = value),
                  selectedColor: AppTheme.primary.withValues(alpha: 0.12),
                  labelStyle: TextStyle(
                    color: _category == value
                        ? AppTheme.primary
                        : const Color(0xFF66708C),
                    fontWeight: FontWeight.w600,
                  ),
                  side: BorderSide(
                    color: _category == value
                        ? AppTheme.primary
                        : const Color(0xFFCBD6E8),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          _label('Mode'),
          Row(
            children: [
              Expanded(
                child: ChoiceChip(
                  label: const Text('Latihan'),
                  selected: _mode == 'latihan',
                  onSelected: (_) => setState(() => _mode = 'latihan'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ChoiceChip(
                  label: const Text('Ujian (waktu)'),
                  selected: _mode == 'ujian',
                  onSelected: (_) => setState(() => _mode = 'ujian'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _label('Jumlah Soal'),
          Wrap(
            spacing: 8,
            children: [
              for (final c in _counts)
                ChoiceChip(
                  label: Text('$c'),
                  selected: _count == c,
                  onSelected: (_) => setState(() => _count = c),
                ),
            ],
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(
              _SheetResult(
                category: _category,
                mode: _mode,
                count: _count,
              ),
            ),
            child: const Text('Mulai Kuis'),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () => Navigator.of(context).pop(
              const _SheetResult(
                category: '',
                mode: '',
                count: 10,
                resetProgress: true,
              ),
            ),
            child: const Text(
              'Reset progres',
              style: TextStyle(color: Color(0xFFC0392B)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: Color(0xFF66708C),
          ),
        ),
      );
}
