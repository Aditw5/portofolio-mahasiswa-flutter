import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) => const Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.code),
        Text('Adi Tiya Wiranda'),
        Text('Teknik Informatika · Universitas AKI'),
      ],
    ),
  );
}
