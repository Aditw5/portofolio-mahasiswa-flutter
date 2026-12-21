import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../data/projects.dart';
import '../theme.dart';
import '../widgets/project_card.dart';

class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({super.key, this.saved = const {}, this.onOpen});
  final Set<String> saved;
  final ValueChanged<Project>? onOpen;
  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> {
  bool grid = false;
  String category = 'Semua';

  @override
  Widget build(BuildContext context) {
    final current = projects
        .where((p) => category == 'Semua' || p.category == category)
        .toList();
    final categories = {'Semua', for (final p in projects) p.category};
    final pad = gutter(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(pad, 12, pad, 10),
          child: Row(
            children: [
              const Expanded(child: Text('Proyek', style: title)),
              IconButton(
                tooltip: 'Daftar',
                isSelected: !grid,
                style: IconButton.styleFrom(
                  backgroundColor: !grid ? pale : null,
                ),
                onPressed: () => setState(() => grid = false),
                icon: const Icon(Icons.view_list_outlined),
              ),
              IconButton(
                tooltip: 'Galeri',
                isSelected: grid,
                style: IconButton.styleFrom(
                  backgroundColor: grid ? pale : null,
                ),
                onPressed: () => setState(() => grid = true),
                icon: const Icon(Icons.grid_view_rounded),
              ),
            ],
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: pad),
          child: Row(
            children: [
              for (final c in categories)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(c),
                    showCheckmark: false,
                    selectedColor: ink,
                    backgroundColor: Colors.white,
                    side: BorderSide(color: c == category ? ink : edge),
                    labelStyle: TextStyle(
                      color: c == category ? Colors.white : ink,
                      fontWeight: FontWeight.w700,
                    ),
                    selected: c == category,
                    onSelected: (_) => setState(() => category = c),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Expanded(
          child: grid
              ? GalleryScreen(
                  key: ValueKey(category),
                  items: current,
                  saved: widget.saved,
                  onOpen: widget.onOpen,
                )
              : ProjectList(
                  key: ValueKey(category),
                  items: current,
                  saved: widget.saved,
                  onOpen: widget.onOpen,
                ),
        ),
      ],
    );
  }
}

class ProjectList extends StatelessWidget {
  const ProjectList({
    super.key,
    required this.items,
    required this.saved,
    required this.onOpen,
  });
  final List<Project> items;
  final Set<String> saved;
  final ValueChanged<Project>? onOpen;
  @override
  Widget build(BuildContext context) => ListView.separated(
    padding: EdgeInsets.symmetric(horizontal: gutter(context), vertical: 4),
    itemCount: items.length,
    separatorBuilder: (_, _) => const Divider(),
    itemBuilder: (_, i) {
      final p = items[i];
      return ProjectCard(
        p,
        compact: true,
        saved: saved.contains(p.id),
        onOpen: onOpen == null ? null : () => onOpen!(p),
      );
    },
  );
}

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({
    super.key,
    required this.items,
    required this.saved,
    required this.onOpen,
  });
  final List<Project> items;
  final Set<String> saved;
  final ValueChanged<Project>? onOpen;
  @override
  Widget build(BuildContext context) {
    final pad = gutter(context);
    final width = MediaQuery.sizeOf(context).width - pad * 2;
    final columns = width > 760
        ? 3
        : width < 260
        ? 1
        : 2;
    final tileWidth = (width - (columns - 1) * 16) / columns;
    final textHeight = math.max(
      1.0,
      MediaQuery.textScalerOf(context).scale(16) / 16,
    );
    return GridView.builder(
      padding: EdgeInsets.fromLTRB(pad, 10, pad, 18),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        mainAxisSpacing: 12,
        crossAxisSpacing: 16,
        mainAxisExtent: tileWidth / 1.46 + 18 + 76 * textHeight,
      ),
      itemCount: items.length,
      itemBuilder: (_, i) {
        final p = items[i];
        return ProjectCard(
          p,
          saved: saved.contains(p.id),
          onOpen: onOpen == null ? null : () => onOpen!(p),
        );
      },
    );
  }
}
