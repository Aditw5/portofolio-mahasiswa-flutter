import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme.dart';
import '../data/projects.dart';
import '../widgets/project_card.dart';

Future<void> openLink(BuildContext context, String url) async {
  try {
    if (await launchUrl(Uri.parse(url))) return;
  } catch (_) {
    if (!context.mounted) return;
  }
  if (context.mounted) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Buka tautan di browser'),
        content: SelectableText(url),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  static const route = '/profil';
  @override
  Widget build(BuildContext context) => ListView(
    padding: pageInsets(context),
    children: [
      const Text('Profil', style: title),
      const SizedBox(height: 22),
      Row(
        children: [
          const CircleAvatar(
            radius: 34,
            backgroundColor: pale,
            backgroundImage: AssetImage('assets/images/person.png'),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Adi Tiya Wiranda', style: title.copyWith(fontSize: 21)),
                const Text('Full-stack developer · Jakarta', style: body),
              ],
            ),
          ),
        ],
      ),
      const SizedBox(height: 18),
      const Text(
        'Saya mulai dari alur kerja pengguna, lalu merancang antarmuka, API, dan cara aplikasi dijalankan di server.',
        style: body,
      ),
      const SizedBox(height: 26),
      const Text('Pendidikan', style: emphasis),
      const SizedBox(height: 5),
      const Text('S1 Teknik Informatika · Universitas AKI', style: body),
      const SizedBox(height: 26),
      const Text('Pengalaman kerja', style: emphasis),
      for (final (period, company, role) in const [
        (
          '2025 — Kini',
          'PLN Nusantara Power',
          'Mengembangkan aplikasi web dan mobile untuk layanan kalibrasi, perbaikan, dan kegiatan teknis laboratorium.',
        ),
        (
          '2023 — 2025',
          'PT Jasa Medika Transmedik',
          'Mengembangkan SIMRS dan integrasi dengan laboratorium, farmasi, serta BPJS.',
        ),
      ]) ...[
        const SizedBox(height: 16),
        Text(period, style: kicker),
        const SizedBox(height: 5),
        Text(company, style: emphasis),
        const SizedBox(height: 4),
        Text(role, style: body),
      ],
      const SizedBox(height: 26),
      const Text('Teknologi', style: emphasis),
      const SizedBox(height: 12),
      const Technologies(skills),
      const SizedBox(height: 26),
      const Text('Kontak', style: emphasis),
      for (final (label, link) in const [
        ('Situs portofolio', 'https://aditw5.github.io/'),
        ('GitHub', 'https://github.com/Aditw5'),
        ('LinkedIn', 'https://www.linkedin.com/in/adi-tiya-wiranda'),
      ]) ...[
        ListTile(
          title: Text(label),
          trailing: const Icon(Icons.arrow_outward),
          contentPadding: EdgeInsets.zero,
          onTap: () => openLink(context, link),
        ),
        const Divider(),
      ],
    ],
  );
}
