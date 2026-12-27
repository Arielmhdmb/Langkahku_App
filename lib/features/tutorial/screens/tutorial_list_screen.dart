import 'package:flutter/material.dart';

import '../../../app/router.dart';
import '../../../data/repositories/tutorial_repository.dart';
import '../../../models/category.dart';
import '../../../models/tutorial.dart';
import '../../../shared/widgets/app_bottom_nav.dart';
import '../widgets/tutorial_card.dart';

class TutorialListScreen extends StatefulWidget {
  const TutorialListScreen({super.key, this.category, this.query});

  final Category? category;
  final String? query;

  @override
  State<TutorialListScreen> createState() => _TutorialListScreenState();
}

class _TutorialListScreenState extends State<TutorialListScreen> {
  final _repository = TutorialRepository.instance;
  String _filter = 'Semua';

  List<Tutorial> _filteredTutorials() {
    var tutorials = widget.category == null
        ? _repository.search(widget.query ?? '')
        : _repository.byCategory(widget.category!.id);
    if (_filter == 'Mudah') {
      tutorials = tutorials
          .where((tutorial) => tutorial.difficulty == 'Mudah')
          .toList();
    } else if (_filter == 'Baru') {
      tutorials = [...tutorials]
        ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    }
    return tutorials;
  }

  @override
  Widget build(BuildContext context) {
    final title =
        widget.category?.name ??
        (widget.query?.isNotEmpty == true
            ? 'Hasil pencarian'
            : 'Semua tutorial');
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: AnimatedBuilder(
        animation: _repository,
        builder: (context, _) {
          final tutorials = _filteredTutorials();
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            children: [
              if (widget.query?.isNotEmpty == true)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text('Kata kunci: ${widget.query}'),
                ),
              Wrap(
                spacing: 8,
                children: ['Semua', 'Mudah', 'Baru'].map((filter) {
                  return ChoiceChip(
                    label: Text(filter),
                    selected: _filter == filter,
                    onSelected: (_) => setState(() => _filter = filter),
                  );
                }).toList(),
              ),
              const SizedBox(height: 12),
              if (tutorials.isEmpty)
                const Padding(
                  padding: EdgeInsets.only(top: 48),
                  child: Column(
                    children: [
                      Icon(
                        Icons.search_off,
                        size: 44,
                        color: Color(0xFF777777),
                      ),
                      SizedBox(height: 10),
                      Text('Tutorial belum tersedia untuk pilihan ini.'),
                    ],
                  ),
                )
              else
                ...tutorials.map(
                  (tutorial) => TutorialCard(
                    tutorial: tutorial,
                    onTap: () => Navigator.pushNamed(
                      context,
                      AppRoutes.tutorialDetail,
                      arguments: tutorial,
                    ),
                  ),
                ),
            ],
          );
        },
      ),
      bottomNavigationBar: const AppBottomNav(selectedIndex: 0),
    );
  }
}
