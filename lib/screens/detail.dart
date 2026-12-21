import 'package:flutter/material.dart';
import '../data/projects.dart';
import '../theme.dart';
import '../widgets/project_card.dart';
import 'profile.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.project, required this.saved});
  final Project project;
  final bool saved;
  @override
  Widget build(BuildContext context) {
    final p = project;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail proyek'),
        leading: IconButton(
          tooltip: 'Kembali',
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: gutter(context),
            vertical: 10,
          ),
          child: FilledButton.icon(
            onPressed: () => Navigator.pop(context, !saved),
            icon: Icon(
              saved
                  ? Icons.bookmark_remove_outlined
                  : Icons.bookmark_add_outlined,
            ),
            label: Text(saved ? 'Hapus dari favorit' : 'Simpan ke favorit'),
          ),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: pageInsets(context),
          children: [
            Align(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 660),
                child: ProjectImage(
                  p,
                  full: true,
                  ratio: p.id.startsWith('ulab') ? 1.24 : 1.83,
                ),
              ),
            ),
            const SizedBox(height: 22),
            Text(p.category.toUpperCase(), style: kicker),
            const SizedBox(height: 6),
            Text(p.name, style: title.copyWith(fontSize: 29)),
            const SizedBox(height: 4),
            Text(p.client, style: body),
            const SizedBox(height: 16),
            Text(p.description, style: body.copyWith(fontSize: 16, color: ink)),
            const SizedBox(height: 24),
            const Text('Teknologi', style: emphasis),
            const SizedBox(height: 10),
            Technologies(p.tech),
            if (p.link != null) ...[
              const SizedBox(height: 14),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: () => openLink(context, p.link!),
                  icon: const Icon(Icons.open_in_new_rounded, size: 18),
                  label: Text(
                    p.id == 'ulabmobile'
                        ? 'Buka Google Play'
                        : 'Buka situs proyek',
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
