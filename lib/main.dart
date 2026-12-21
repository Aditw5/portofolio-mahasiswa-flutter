import 'data/projects.dart';
import 'screens/detail.dart';
import 'package:flutter/material.dart';
import 'screens/home.dart';
import 'screens/projects.dart';
import 'screens/profile.dart';
import 'theme.dart';

void main() => runApp(const AdiFolio());

class AdiFolio extends StatelessWidget {
  const AdiFolio({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'AdiFolio',
    theme: portfolioTheme,
    routes: {
      ProfileScreen.route: (_) => Scaffold(
        appBar: AppBar(title: const Text('Tentang saya')),
        body: const SafeArea(child: ProfileScreen()),
      ),
    },
    home: const PortfolioShell(),
  );
}

class PortfolioShell extends StatefulWidget {
  const PortfolioShell({super.key});
  @override
  State<PortfolioShell> createState() => _PortfolioShellState();
}

class _PortfolioShellState extends State<PortfolioShell> {
  int index = 0;
  void openProject(Project project) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => DetailScreen(project: project)),
    );
  }

  void select(int value) => setState(() => index = value);
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: IndexedStack(
        index: index,
        children: [
          HomeScreen(
            onBrowse: () => select(1),
            onProfile: () => Navigator.pushNamed(context, ProfileScreen.route),
            onOpen: openProject,
          ),
          ProjectsScreen(onOpen: openProject),
          const ProfileScreen(),
        ],
      ),
    ),
    bottomNavigationBar: DecoratedBox(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: edge)),
      ),
      child: BottomNavigationBar(
        currentIndex: index,
        onTap: select,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        elevation: 0,
        selectedItemColor: accent,
        unselectedItemColor: muted,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w800),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home_rounded),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_outlined),
            activeIcon: Icon(Icons.grid_view_rounded),
            label: 'Proyek',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            activeIcon: Icon(Icons.person_rounded),
            label: 'Profil',
          ),
        ],
      ),
    ),
  );
}
