import 'package:flutter/material.dart';

import '../parametre/parametre.dart';
import '../portefeuil/portefeuil.dart';
import '../suivi/page.dart';
import 'acceuilPage.dart';

class Menu extends StatefulWidget {
  const Menu({super.key});

  @override
  State<Menu> createState() => _MenuState();
}

class _MenuState extends State<Menu> {
  int _currentIndex = 0;

  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }


  // Pages to display
  final List<Widget> _pages = [
    const acceuilPage(),
    const PortefeuillePage(),
    const suiviRecommandation(),
    const parametre(),
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.white,
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          selectedItemColor: Colors.green, // Couleur de l’élément sélectionné
          unselectedItemColor: Colors.grey, // Couleur des icônes non sélectionnés
          type: BottomNavigationBarType.fixed, // Empêche l’animation de déplacement
          elevation: 10, // Ajoute une ombre sous la barre
          items: [
            BottomNavigationBarItem(
                icon: Image.asset("assets/image/home.png", width: 30),
                activeIcon: Image.asset("assets/image/home.png", width: 35),
                label: ''
            ),
            BottomNavigationBarItem(
                icon: Image.asset("assets/image/greenwallet.png", width: 30),
                activeIcon: Image.asset("assets/image/greenwallet.png", width: 35),
                label: ''
            ),
            BottomNavigationBarItem(
                icon: Image.asset("assets/image/casque.png", width: 30),
                activeIcon: Image.asset("assets/image/casque.png", width: 35),
                label: ''
            ),
            BottomNavigationBarItem(
                icon: Image.asset("assets/image/settings.png", width: 30),
                activeIcon: Image.asset("assets/image/settings.png", width: 35),
                label: ''
            ),
          ],
        ),
    );
  }
}

// Example Pages
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.home, size: 64, color: Colors.blue),
          SizedBox(height: 20),
          Text(
            'Home Page',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search, size: 64, color: Colors.green),
          SizedBox(height: 20),
          Text(
            'Search Page',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.person, size: 64, color: Colors.orange),
          SizedBox(height: 20),
          Text(
            'Profile Page',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.settings, size: 64, color: Colors.purple),
          SizedBox(height: 20),
          Text(
            'Settings Page',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}