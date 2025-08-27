import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BottomNavigation + TabBar',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // Lista de telas do BottomNavigation
  final List<Widget> _screens = [
    const Center(child: Text('Módulo 1')),
    const Module2Screen(), // Tela com TabBar
    const Center(child: Text('Módulo 3')),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Navegation Bar')),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'M1'),
          BottomNavigationBarItem(icon: Icon(Icons.tab), label: 'M2'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'M3'),
        ],
      ),
    );
  }
}

// Tela do Módulo 2 com TabBar
class Module2Screen extends StatelessWidget {
  const Module2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          Material(
            color: Colors.green,
            child: TabBar(
              tabs: const [
                Tab(text: 'Tab 1'),
                Tab(text: 'Tab 2'),
                Tab(text: 'Tab 3'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                Center(child: Text('Conteúdo da Tab 1')),
                Center(child: Text('Conteúdo da Tab 2')),
                Center(child: Text('Conteúdo da Tab 3')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
