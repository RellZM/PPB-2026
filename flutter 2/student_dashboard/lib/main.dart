import 'package:flutter/material.dart';

void main() => runApp(const StudentDashboardApp());

class StudentDashboardApp extends StatelessWidget {
  const StudentDashboardApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Student Dashboard',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1565F0)),
          useMaterial3: true,
        ),
        home: const MainPage(),
      );
}

const _primary = Color(0xFF1565F0);

class MenuItem {
  final String title;
  final IconData icon;
  final Color color;
  final List<String> items;
  const MenuItem(this.title, this.icon, this.color, this.items);
}

const menus = [
  MenuItem('Flutter', Icons.code, Color(0xFFD6E8FB),
      ['Widget & Layout', 'StatefulWidget', 'setState()', 'Navigation']),
  MenuItem('Courses', Icons.school, Color(0xFFFFE9C7),
      ['Pemrograman Mobile', 'Basis Data', 'Jaringan Komputer', 'Rekayasa Perangkat Lunak']),
  MenuItem('Materials', Icons.menu_book, Color(0xFFD5F5D8),
      ['Modul 1 - Pengenalan Dart', 'Modul 2 - Widget', 'Modul 3 - State', 'Modul 4 - Navigasi']),
  MenuItem('Assignments', Icons.assignment, Color(0xFFE6DAFB),
      ['Tugas 1 - Hello Flutter', 'Tugas 2 - Layout', 'Tugas 3 - Student Dashboard']),
  MenuItem('Grades', Icons.grade, Color(0xFFFFD9DE),
      ['UTS: 85', 'Tugas: 90', 'Praktikum: 88', 'UAS: -']),
];

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _tab = 0;
  int _counter = 0;
  bool _isFavorite = false;

  void _openMenu(MenuItem m) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => MenuPage(menu: m)));

  @override
  Widget build(BuildContext context) {
    final pages = [
      _home(),
      ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final m in menus)
            Card(
              child: ListTile(
                leading: CircleAvatar(backgroundColor: m.color, child: Icon(m.icon)),
                title: Text(m.title),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _openMenu(m),
              ),
            ),
        ],
      ),
      const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(radius: 48, child: Icon(Icons.person, size: 48)),
            SizedBox(height: 12),
            Text('Andi Saputra', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text('NIM 2024001 • TI-2A'),
          ],
        ),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: _primary,
        foregroundColor: Colors.white,
        title: const Text('Student Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [IconButton(icon: const Icon(Icons.notifications_none), onPressed: () {})],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'Courses'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _home() => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Hello, Student!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const Text('Welcome to Mobile Programming'),
          const SizedBox(height: 12),
          _profileCard(),
          const SizedBox(height: 12),
          _counterCard(),
          const SizedBox(height: 16),
          const Text('Learning Menu', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.6,
            children: [
              for (final m in menus)
                InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => _openMenu(m),
                  child: Ink(
                    decoration: BoxDecoration(color: m.color, borderRadius: BorderRadius.circular(16)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(m.icon, size: 32),
                        Text(m.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ],
      );

  Widget _profileCard() => Card(
        color: _primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const CircleAvatar(radius: 30, backgroundColor: Colors.white, child: Icon(Icons.person, size: 36)),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Andi Saputra',
                        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                    Text('Teknik Informatika', style: TextStyle(color: Colors.white)),
                    Text('NIM 2024001 • TI-2A', style: TextStyle(color: Colors.white70)),
                  ],
                ),
              ),
              IconButton(
                icon: Icon(_isFavorite ? Icons.favorite : Icons.favorite_border, color: Colors.white),
                onPressed: () => setState(() => _isFavorite = !_isFavorite),
              ),
            ],
          ),
        ),
      );

  Widget _counterCard() => Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: Text('Interactive Counter', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              Text('$_counter', style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: _primary)),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FilledButton(
                    onPressed: () => setState(() {
                      if (_counter > 0) _counter--; // minimum 0
                    }),
                    child: const Icon(Icons.remove),
                  ),
                  const SizedBox(width: 12),
                  FilledButton(onPressed: () => setState(() => _counter++), child: const Icon(Icons.add)),
                  const SizedBox(width: 12),
                  FilledButton.tonal(onPressed: () => setState(() => _counter = 0), child: const Icon(Icons.refresh)),
                ],
              ),
            ],
          ),
        ),
      );
}

class MenuPage extends StatelessWidget {
  final MenuItem menu;
  const MenuPage({super.key, required this.menu});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(menu.title), backgroundColor: menu.color),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            for (final i in menu.items)
              Card(child: ListTile(leading: Icon(menu.icon), title: Text(i))),
          ],
        ),
      );
}
