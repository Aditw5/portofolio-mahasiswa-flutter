import 'package:flutter/material.dart';
import '../data/projects.dart';
import '../theme.dart';
import '../widgets/project_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    this.onBrowse,
    this.onProfile,
    this.onOpen,
    this.saved = const {},
  });
  final VoidCallback? onBrowse;
  final VoidCallback? onProfile;
  final ValueChanged<Project>? onOpen;
  final Set<String> saved;

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 700;
    final small = MediaQuery.sizeOf(context).width < 370;
    return ListView(
      key: const PageStorageKey('home'),
      padding: pageInsets(context),
      children: [
        Row(
          children: [
            const Icon(Icons.code_rounded, size: 26, color: accent),
            const SizedBox(width: 7),
            const Text('AdiFolio', style: emphasis),
            const Spacer(),
            const Icon(Icons.place_outlined, size: 16, color: muted),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                'Jakarta',
                style: body.copyWith(fontSize: 13),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: 25),
        Row(
          children: [
            Expanded(
              flex: wide ? 6 : 5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'FULL-STACK DEVELOPER',
                    style: kicker.copyWith(
                      fontSize: small ? 9 : 11,
                      letterSpacing: small ? 0.7 : 1.1,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Adi Tiya Wiranda',
                    style: title.copyWith(
                      fontSize: wide
                          ? 52
                          : small
                          ? 31
                          : 37,
                      letterSpacing: wide ? -2.3 : -1.5,
                      height: 1.09,
                    ),
                  ),
                  if (wide) ...[
                    const SizedBox(height: 17),
                    const _Intro(),
                    const SizedBox(height: 20),
                    _ProfileButton(onProfile),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: wide ? 4 : 3,
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  Container(
                    height: wide
                        ? 248
                        : small
                        ? 112
                        : 136,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE5ECFA),
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(220),
                        bottom: Radius.circular(15),
                      ),
                    ),
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.asset(
                      'assets/images/person.png',
                      height: wide
                          ? 275
                          : small
                          ? 132
                          : 158,
                      fit: BoxFit.contain,
                      alignment: Alignment.bottomCenter,
                      semanticLabel: 'Foto profil Adit',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        if (!wide) ...[
          const SizedBox(height: 17),
          const _Intro(),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerLeft,
            child: _ProfileButton(onProfile),
          ),
        ],
        const SizedBox(height: 28),
        const Divider(),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: Text(
                'Karya pilihan',
                style: title.copyWith(fontSize: small ? 19 : 22),
              ),
            ),
            TextButton(onPressed: onBrowse, child: const Text('Lihat semua')),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final p in projects.take(2)) ...[
              if (p != projects.first) const SizedBox(width: 16),
              Expanded(
                child: ProjectCard(
                  p,
                  saved: saved.contains(p.id),
                  onOpen: onOpen == null ? null : () => onOpen!(p),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 26),
        const Text('Teknologi', style: title),
        const SizedBox(height: 14),
        const Technologies(skills),
      ],
    );
  }
}

class _Intro extends StatelessWidget {
  const _Intro();
  @override
  Widget build(BuildContext context) => const Text(
    'Saya Adit, mahasiswa Teknik Informatika di Universitas AKI. Saya membangun aplikasi untuk laboratorium kalibrasi dan rumah sakit.',
    style: body,
  );
}

class _ProfileButton extends StatelessWidget {
  const _ProfileButton(this.onTap);
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) => FilledButton.icon(
    onPressed: onTap,
    iconAlignment: IconAlignment.end,
    icon: const Icon(Icons.arrow_forward_rounded, size: 18),
    label: const Text('Tentang saya'),
  );
}
