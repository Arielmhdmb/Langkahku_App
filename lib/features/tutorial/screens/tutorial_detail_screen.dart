import 'package:flutter/material.dart';

import '../../../data/repositories/tutorial_repository.dart';
import '../../../models/tutorial.dart';

class TutorialDetailScreen extends StatefulWidget {
  const TutorialDetailScreen({super.key, required this.tutorial});

  final Tutorial tutorial;

  @override
  State<TutorialDetailScreen> createState() => _TutorialDetailScreenState();
}

class _TutorialDetailScreenState extends State<TutorialDetailScreen> {
  final _repository = TutorialRepository.instance;
  int _stepIndex = 0;

  @override
  Widget build(BuildContext context) {
    final steps = widget.tutorial.steps;
    if (steps.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.tutorial.title)),
        body: const Center(child: Text('Langkah tutorial belum tersedia.')),
      );
    }
    final step = steps[_stepIndex];
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.tutorial.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          AnimatedBuilder(
            animation: _repository,
            builder: (context, _) => IconButton(
              tooltip: _repository.isFavorite(widget.tutorial.id)
                  ? 'Hapus dari favorit'
                  : 'Simpan ke favorit',
              onPressed: () {
                if (_repository.user == null) {
                  Navigator.pushNamed(context, '/login');
                } else {
                  _repository.toggleFavorite(widget.tutorial.id);
                }
              },
              icon: Icon(
                _repository.isFavorite(widget.tutorial.id)
                    ? Icons.bookmark
                    : Icons.bookmark_border,
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(widget.tutorial.summary, style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 18),
          LinearProgressIndicator(value: (_stepIndex + 1) / steps.length),
          const SizedBox(height: 8),
          Text('Langkah ${_stepIndex + 1} dari ${steps.length}'),
          const SizedBox(height: 18),
          Container(
            height: 170,
            decoration: BoxDecoration(
              color: const Color(0xFFEAF2FC),
              border: Border.all(color: const Color(0xFFD0D0C8)),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Center(
              child: Icon(
                Icons.menu_book_outlined,
                size: 54,
                color: Color(0xFF4D78AA),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            '${_stepIndex + 1}. ${step.title}',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(
            step.description,
            style: const TextStyle(fontSize: 16, height: 1.45),
          ),
          if (step.tip != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFE5F0FF),
                border: Border.all(color: const Color(0xFF2F80ED)),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'Tips: ${step.tip}',
                style: const TextStyle(fontSize: 15),
              ),
            ),
          ],
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(20, 8, 20, 12),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: _stepIndex == 0
                    ? null
                    : () => setState(() => _stepIndex--),
                child: const Text('Kembali'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton(
                onPressed: () {
                  if (_stepIndex == steps.length - 1) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Tutorial selesai. Bagus!')),
                    );
                  } else {
                    setState(() => _stepIndex++);
                  }
                },
                child: Text(
                  _stepIndex == steps.length - 1 ? 'Selesai' : 'Lanjut',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
