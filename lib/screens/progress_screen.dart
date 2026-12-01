import 'package:flutter/material.dart';

import '../data/app_database.dart';
import '../models/models.dart';
import '../theme.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  Map<String, Stats> _byCategory = {};
  List<Map<String, dynamic>> _sessions = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final db = AppDatabase.instance;
    final byCategory = await db.statsByCategory();
    final sessions = await db.recentSessions();
    if (!mounted) return;
    setState(() {
      _byCategory = byCategory;
      _sessions = sessions;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Progres Belajar')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                children: [
                  _sectionTitle('Akurasi per Materi'),
                  const SizedBox(height: 12),
                  if (_byCategory.isEmpty)
                    const _EmptyBox('Belum ada data. Mulai kuis dari beranda.')
                  else
                    for (final entry in _byCategory.entries) ...[
                      _accuracyCard(entry.key, entry.value),
                      const SizedBox(height: 10),
                    ],
                  const SizedBox(height: 16),
                  _sectionTitle('Riwayat Sesi Terakhir'),
                  const SizedBox(height: 12),
                  if (_sessions.isEmpty)
                    const _EmptyBox('Belum ada sesi kuis yang tersimpan.')
                  else
                    for (final s in _sessions) ...[
                      _sessionTile(s),
                      const SizedBox(height: 10),
                    ],
                ],
              ),
            ),
    );
  }

  Widget _sectionTitle(String title) => Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: const Color(0xFF12203A),
            ),
      );

  Widget _accuracyCard(String category, Stats stats) {
    final color = AppTheme.categoryColor(category);
    final accuracy = stats.accuracy.round();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(Icons.school_outlined, size: 20, color: color),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    category,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF12203A),
                    ),
                  ),
                ),
                Text(
                  '$accuracy%',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: accuracy >= 73 ? AppTheme.success : AppTheme.accent,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: accuracy / 100,
                minHeight: 8,
                backgroundColor: const Color(0xFFF0F2F7),
                valueColor: AlwaysStoppedAnimation(
                  accuracy >= 73 ? AppTheme.success : AppTheme.accent,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${stats.correct} benar dari ${stats.answered} soal terjawab '
              '· ${AppTheme.categoryName(category)}',
              style: const TextStyle(
                fontSize: 12.5,
                color: Color(0xFF66708C),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sessionTile(Map<String, dynamic> s) {
    final category = s['category'] as String;
    final mode = s['mode'] as String;
    final correct = s['correct'] as int;
    final total = s['total'] as int;
    final score = (s['score'] as num).toDouble();
    final color = AppTheme.categoryColor(category);
    final finished = DateTime.parse(s['finished_at'] as String);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                category,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: color,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${mode == 'ujian' ? 'Ujian' : 'Latihan'} · '
                    '$correct/$total benar',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF12203A),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    _formatDate(finished),
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF66708C),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: (score >= 73
                        ? AppTheme.success
                        : AppTheme.danger)
                    .withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '${score.round()}',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: score >= 73 ? AppTheme.success : AppTheme.danger,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime d) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
      'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des',
    ];
    final hh = d.hour.toString().padLeft(2, '0');
    final mm = d.minute.toString().padLeft(2, '0');
    return '${d.day} ${months[d.month - 1]} ${d.year} · $hh:$mm';
  }
}

class _EmptyBox extends StatelessWidget {
  final String text;
  const _EmptyBox(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE6EAF2)),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 14,
          color: Color(0xFF66708C),
        ),
      ),
    );
  }
}
