import 'package:flutter/material.dart';
import 'screens/home.dart';

void main() => runApp(const AdiFolio());

class AdiFolio extends StatelessWidget {
  const AdiFolio({super.key});

  @override
  Widget build(BuildContext context) => const MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'AdiFolio',
    home: Scaffold(body: SafeArea(child: HomeScreen())),
  );
}
