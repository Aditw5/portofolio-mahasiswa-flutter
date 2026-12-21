import 'package:flutter/material.dart';
import '../data/projects.dart';
import '../theme.dart';
import 'projects.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({
    super.key,
    required this.saved,
    required this.onOpen,
    required this.onBrowse,
  });
  final Set<String> saved;
  final ValueChanged<Project> onOpen;
  final VoidCallback onBrowse;

  @override
  Widget build(BuildContext context) {
    final items = projects.where((p) => saved.contains(p.id)).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(
            gutter(context),
            20,
            gutter(context),
            16,
          ),
          child: const Text('Favorit', style: title),
        ),
        Expanded(
          child: items.isNotEmpty
              ? ProjectList(items: items, saved: saved, onOpen: onOpen)
              : Center(
                  child: SingleChildScrollView(
                    padding: pageInsets(context),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.bookmark_border_rounded,
                          size: 48,
                          color: accent,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Belum ada proyek tersimpan',
                          textAlign: TextAlign.center,
                          style: emphasis,
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Buka detail proyek dan pilih Simpan ke favorit.',
                          textAlign: TextAlign.center,
                          style: body,
                        ),
                        const SizedBox(height: 18),
                        FilledButton(
                          onPressed: onBrowse,
                          child: const Text('Jelajahi proyek'),
                        ),
                      ],
                    ),
                  ),
                ),
        ),
      ],
    );
  }
}
