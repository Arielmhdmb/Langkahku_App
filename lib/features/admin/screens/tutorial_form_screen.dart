import 'package:flutter/material.dart';

import '../../../data/repositories/tutorial_repository.dart';
import '../../../models/tutorial.dart';

class TutorialFormScreen extends StatefulWidget {
  const TutorialFormScreen({super.key, this.tutorial});

  final Tutorial? tutorial;

  @override
  State<TutorialFormScreen> createState() => _TutorialFormScreenState();
}

class _TutorialFormScreenState extends State<TutorialFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _title;
  late final TextEditingController _summary;
  late String _categoryId;
  String _difficulty = 'Mudah';

  @override
  void initState() {
    super.initState();
    _title = TextEditingController(text: widget.tutorial?.title ?? '');
    _summary = TextEditingController(text: widget.tutorial?.summary ?? '');
    final categories = TutorialRepository.instance.categories;
    final tutorial = widget.tutorial;
    _categoryId =
        tutorial != null &&
            categories.any((category) => category.id == tutorial.categoryId)
        ? tutorial.categoryId
        : categories.first.id;
    _difficulty = widget.tutorial?.difficulty ?? 'Mudah';
  }

  @override
  void dispose() {
    _title.dispose();
    _summary.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final repository = TutorialRepository.instance;
    if (widget.tutorial == null) {
      repository.addTutorial(
        title: _title.text.trim(),
        categoryId: _categoryId,
        difficulty: _difficulty,
        summary: _summary.text.trim(),
      );
    } else {
      repository.updateTutorial(
        id: widget.tutorial!.id,
        title: _title.text.trim(),
        categoryId: _categoryId,
        difficulty: _difficulty,
        summary: _summary.text.trim(),
      );
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final categories = TutorialRepository.instance.categories;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.tutorial == null ? 'Tambah tutorial' : 'Edit tutorial',
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            TextFormField(
              controller: _title,
              decoration: const InputDecoration(
                labelText: 'Judul',
                border: OutlineInputBorder(),
              ),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Judul wajib diisi.'
                  : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _summary,
              minLines: 2,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Ringkasan',
                border: OutlineInputBorder(),
              ),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Ringkasan wajib diisi.'
                  : null,
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              initialValue: _categoryId,
              decoration: const InputDecoration(
                labelText: 'Kategori',
                border: OutlineInputBorder(),
              ),
              items: categories
                  .map(
                    (category) => DropdownMenuItem(
                      value: category.id,
                      child: Text(category.name),
                    ),
                  )
                  .toList(),
              onChanged: (value) => setState(() => _categoryId = value!),
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              initialValue: _difficulty,
              decoration: const InputDecoration(
                labelText: 'Tingkat kesulitan',
                border: OutlineInputBorder(),
              ),
              items: const ['Mudah', 'Sedang', 'Sulit']
                  .map(
                    (value) =>
                        DropdownMenuItem(value: value, child: Text(value)),
                  )
                  .toList(),
              onChanged: (value) => setState(() => _difficulty = value!),
            ),
            const SizedBox(height: 22),
            FilledButton(
              onPressed: _save,
              child: const Text('Simpan tutorial'),
            ),
          ],
        ),
      ),
    );
  }
}
