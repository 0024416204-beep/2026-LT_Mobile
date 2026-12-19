import 'package:flutter/material.dart';
import 'travel_tabs.dart';
import 'user_form_page.dart';

void main() {
  runApp(const Lab2App());
}

class Lab2App extends StatelessWidget {
  const Lab2App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const Lab2Shell(),
    );
  }
}

class Lab2Shell extends StatefulWidget {
  const Lab2Shell({super.key});

  @override
  State<Lab2Shell> createState() => _Lab2ShellState();
}

class _Lab2ShellState extends State<Lab2Shell> {
  int _selectedIndex = 0;
  String _selectedDrawerItem = 'Hộp thư';

  void _onDrawerTap(String title) {
    setState(() {
      _selectedDrawerItem = title;
      _selectedIndex = 0;
    });
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final tabs = [
      const TravelTabsView(),
      const Padding(
        padding: EdgeInsets.all(16),
        child: TextField(
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.search),
            hintText: 'Tìm kiếm...',
            border: OutlineInputBorder(),
          ),
        ),
      ),
      const UserFormView(),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Ngân')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              accountName: Text('Ngân'),
              accountEmail: Text('github.com/0024416204-beep'),
              currentAccountPicture: CircleAvatar(
                child: Icon(Icons.person, size: 36),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.inbox),
              title: const Text('Hộp thư'),
              selected: _selectedDrawerItem == 'Hộp thư',
              onTap: () => _onDrawerTap('Hộp thư'),
            ),
            ListTile(
              leading: const Icon(Icons.mail),
              title: const Text('Chính'),
              selected: _selectedDrawerItem == 'Chính',
              onTap: () => _onDrawerTap('Chính'),
            ),
            ListTile(
              leading: const Icon(Icons.group),
              title: const Text('Mạng xã hội'),
              selected: _selectedDrawerItem == 'Mạng xã hội',
              onTap: () => _onDrawerTap('Mạng xã hội'),
            ),
            ListTile(
              leading: const Icon(Icons.local_offer),
              title: const Text('Khuyến mãi'),
              selected: _selectedDrawerItem == 'Khuyến mãi',
              onTap: () => _onDrawerTap('Khuyến mãi'),
            ),
          ],
        ),
      ),
      body: tabs[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Trang chủ'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Tìm kiếm'),
          BottomNavigationBarItem(icon: Icon(Icons.camera_alt), label: 'Chụp ảnh'),
        ],
      ),
    );
  }
}