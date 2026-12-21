import 'theme.dart';
import 'package:flutter/material.dart';
import 'screens/home.dart';

void main() => runApp(const AdiFolio());

class AdiFolio extends StatelessWidget {
  const AdiFolio({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    theme: portfolioTheme,
    debugShowCheckedModeBanner: false,
    title: 'AdiFolio',
    home: const Scaffold(body: SafeArea(child: HomeScreen())),
  );
}
