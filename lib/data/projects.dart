import 'package:flutter/foundation.dart';

@immutable
class Project {
  const Project(
    this.id,
    this.name,
    this.category,
    this.client,
    this.description,
    this.tech, {
    this.link,
  });
  final String id;
  final String name;
  final String category;
  final String client;
  final String description;
  final List<String> tech;
  final String? link;
  String get image => 'assets/images/$id.png';
}

const projects = [
  Project(
    'ulabmobile',
    'ULAB Mobile',
    'Mobile',
    'Google Play',
    'Pelanggan dapat mendaftarkan alat, memantau proses kalibrasi dan perbaikan, serta membuka sertifikat digital dari ponsel. Notifikasi memberi kabar saat status layanan berubah.',
    ['Flutter', 'Golang', 'Firebase / FCM'],
    link: 'https://play.google.com/store/apps/details?id=id.ulabumro.mobile',
  ),
  Project(
    'ulab',
    'U-Lab UMRO',
    'Web',
    'PLN Nusantara Power',
    'Tim laboratorium mengelola layanan kalibrasi dalam satu aplikasi web. Pekerjaan yang terkait dengan setiap layanan dapat ditelusuri dalam satu alur operasional.',
    ['Laravel', 'Vue.js', 'TypeScript', 'PostgreSQL'],
    link: 'https://ulabumro.id/',
  ),
  Project(
    'vibration',
    'Vibration Monitoring',
    'Web',
    'PLN Nusantara Power',
    'Tim inspeksi mencatat hasil pengukuran getaran per aset. Grafik tren memudahkan perbandingan antarperiode sebelum tim menyusun laporan teknis.',
    ['Laravel', 'Vue.js', 'PostgreSQL'],
  ),
  Project(
    'ASCI',
    'ASCI',
    'AI & Data',
    'Innovation Gateway 2026',
    'Sistem ini mengotomatiskan pembacaan alat ukur, pengolahan hasil kalibrasi, dan penerbitan sertifikat digital.',
    ['Laravel', 'Vue.js', 'Python / AI'],
  ),
  Project(
    'rscm',
    'RSCM Remunerasi',
    'Backend',
    'Integrasi rumah sakit',
    'Layanan API menghubungkan data operasional rumah sakit dengan sistem remunerasi. Kedua aplikasi bertukar data melalui antarmuka yang sama.',
    ['Laravel', 'REST API', 'PostgreSQL'],
  ),
  Project(
    'rsgj',
    'RS Gunung Jati',
    'Backend',
    'Integrasi layanan kesehatan',
    'Integrasi sistem informasi rumah sakit menghubungkan layanan laboratorium, farmasi, dan BPJS untuk mendukung pekerjaan petugas.',
    ['Laravel', 'REST API', 'PostgreSQL'],
  ),
];

const skills = [
  'Flutter',
  'Laravel',
  'Vue.js',
  'TypeScript',
  'Golang',
  'PostgreSQL',
  'MongoDB',
  'Nginx',
];
