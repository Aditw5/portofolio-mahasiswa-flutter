import 'package:flutter/material.dart';
import '../data/projects.dart';
import '../theme.dart';

class ProjectImage extends StatelessWidget {
  const ProjectImage(
    this.project, {
    super.key,
    this.ratio = 1.65,
    this.full = false,
  });
  final Project project;
  final double ratio;
  final bool full;
  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(14),
    child: AspectRatio(
      aspectRatio: ratio,
      child: ColoredBox(
        color: pale,
        child: Image.asset(
          project.image,
          excludeFromSemantics: true,
          fit: full ? BoxFit.contain : BoxFit.cover,
          cacheWidth: full ? 1400 : 720,
          alignment: project.id == 'ulabmobile'
              ? const Alignment(0, -.46)
              : Alignment.center,
        ),
      ),
    ),
  );
}

class ProjectCard extends StatelessWidget {
  const ProjectCard(
    this.project, {
    super.key,
    this.onOpen,
    this.saved = false,
    this.compact = false,
  });
  final Project project;
  final VoidCallback? onOpen;
  final bool saved;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final arrow = Icon(
      saved ? Icons.bookmark_rounded : Icons.arrow_outward_rounded,
      size: 20,
      color: saved ? accent : muted,
    );
    final heading = Text(
      project.name,
      style: emphasis,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
    final subtitle = Text(
      project.category,
      style: body.copyWith(
        fontSize: 12,
        color: accent,
        fontWeight: FontWeight.w700,
      ),
    );
    return Semantics(
      button: true,
      label: saved ? 'Disimpan' : null,
      child: InkWell(
        onTap: onOpen,
        borderRadius: BorderRadius.circular(14),
        child: compact
            ? Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Row(
                  children: [
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width < 380 ? 74 : 106,
                      child: ProjectImage(project, ratio: 1.16),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          subtitle,
                          heading,
                          Text(
                            project.tech.take(2).join(' · '),
                            style: body.copyWith(fontSize: 12),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 6),
                    arrow,
                  ],
                ),
              )
            : Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProjectImage(project, ratio: 1.46),
                  const SizedBox(height: 11),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: heading),
                      arrow,
                    ],
                  ),
                  const SizedBox(height: 3),
                  subtitle,
                ],
              ),
      ),
    );
  }
}

class Technologies extends StatelessWidget {
  const Technologies(this.items, {super.key});
  final List<String> items;
  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      for (final item in items)
        DecoratedBox(
          decoration: BoxDecoration(
            border: Border.all(color: edge),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            child: Text(
              item,
              style: body.copyWith(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: ink,
              ),
            ),
          ),
        ),
    ],
  );
}
