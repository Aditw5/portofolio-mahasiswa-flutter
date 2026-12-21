import 'package:shared_preferences/shared_preferences.dart';
import 'screens/favorites.dart';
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
  static const key = 'saved-projects';
  Set<String> saved = {};
  bool modified = false;

  @override
  void initState() {
    super.initState();
    restore();
  }

  Future<void> restore() async {
    try {
      final store = await SharedPreferences.getInstance();
      final ids = store.getStringList(key) ?? [];
      if (!mounted || modified) return;
      setState(
        () =>
            saved = ids.where((id) => projects.any((p) => p.id == id)).toSet(),
      );
    } catch (_) {
      if (mounted)
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Favorit sebelumnya tidak dapat dimuat.'),
          ),
        );
    }
  }

  Future<void> persist() async {
    try {
      final store = await SharedPreferences.getInstance();
      if (await store.setStringList(key, saved.toList())) return;
    } catch (_) {
      if (!mounted) return;
    }
    if (mounted)
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Perubahan hanya tersedia selama sesi ini.'),
        ),
      );
  }

  Future<void> openProject(Project project) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute<bool>(
        builder: (_) =>
            DetailScreen(project: project, saved: saved.contains(project.id)),
      ),
    );
    if (!mounted || result == null) return;
    setState(() {
      modified = true;
      if (result) {
        saved.add(project.id);
      } else {
        saved.remove(project.id);
      }
    });
    await persist();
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
            saved: saved,
          ),
          ProjectsScreen(onOpen: openProject, saved: saved),
          FavoritesScreen(
            saved: saved,
            onOpen: openProject,
            onBrowse: () => select(1),
          ),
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
            icon: Icon(Icons.bookmark_border_rounded),
            activeIcon: Icon(Icons.bookmark_rounded),
            label: 'Favorit',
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
