import 'package:flutter/material.dart';
import 'package:source_code/pages/epargne/depot.dart';
import 'package:source_code/pages/epargne/retraitCode.dart';

import 'choixSuppression.dart';

class caisse extends StatefulWidget {
  const caisse({super.key});

  @override
  State<caisse> createState() => _caisseState();
}

class _caisseState extends State<caisse> {
  int _selectedIndex = 0;
  bool _obscureText = true;
  String text = "1258555";

  bool voirPlus = false;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          "Frais de scolarité",
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(2.0),
            child: IconButton(
              onPressed: () {},
              icon: Image.asset("assets/image/account.png"),
            ),
          ),
        ],
      ),
      body: Container(
        color: const Color(0xFFEBEBEB),
        child: Column(
          children: [
            // Solde disponible
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height * 0.18,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Color(0xFF082D18), // Dark Green
                    Color(0xFF198E4B), // Light Green
                  ],
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 20.0),
                  Container(
                    width: MediaQuery.of(context).size.width * 0.95,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE2EEE8),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Solde disponible",
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Row(
                                children: [
                                  Text(
                                    _obscureText ? '*' * text.length : text,
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                  IconButton(
                                    icon: Icon(
                                      _obscureText
                                          ? Icons.visibility_off
                                          : Icons.visibility,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        _obscureText = !_obscureText;
                                      });
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Image.asset("assets/image/securefolder.png"),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20.0),

            // Boutons (Retrait, Dépôt, Transfert)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildButton("Retrait", Colors.red.shade700, () {Navigator.push(context, MaterialPageRoute(builder: (context) => const retraitCode(),));}),
                  _buildButton("Dépôt", Colors.green.shade900, () {Navigator.push(context, MaterialPageRoute(builder: (context) => const depot(),));}),
                  _buildButton("Supprimer", Colors.black, () {Navigator.push(context, MaterialPageRoute(builder: (context) => const choixSuppression(),));}),
                ],
              ),
            ),

            const SizedBox(height: 20.0),

            // Historique des transactions
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset("assets/image/itemList.png"),
                  const Text(
                    "Mon historique des transactions",
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                  InkWell(
                    onTap: () {
                      setState(() {
                        voirPlus = !voirPlus;
                      });
                    },
                    child: Text(
                      "Voir tout",
                      style: TextStyle(color: Colors.green.shade900),
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 10.0),

            // Liste des transactions
            voirPlus
                ? Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: ListView.builder(
                  itemCount: 8,
                  itemBuilder: (context, index) {
                    return Card(
                      color: Colors.white,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        title: const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(
                              "Votre caisse a été créditée de",
                              style: TextStyle(fontSize: 10),
                            ),
                            Text(
                              "+20 000 FCFA",
                              style: TextStyle(fontSize: 10,color: Colors.green),
                            ),
                          ],
                        ),
                        leading: Image.asset("assets/image/sendmail.png"),
                        trailing: const Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '1-10-2024',
                              style: TextStyle(
                                  color: Colors.green, fontSize: 10),
                            ),
                            Text(
                              "11:52",
                              style: TextStyle(
                                  color: Colors.black, fontSize: 10),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            )
                : SizedBox(),
          ],
        ),
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        elevation: 10,
        items: [
          _buildBottomNavItem("assets/image/home.png"),
          _buildBottomNavItem("assets/image/greenwallet.png"),
          _buildBottomNavItem("assets/image/casque.png"),
          _buildBottomNavItem("assets/image/settings.png"),
        ],
      ),
    );
  }

  /// Widget pour les boutons (Retrait, Dépôt, Transfert)
  Widget _buildButton(String label, Color color, VoidCallback onPressed) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.3,
      child: ElevatedButton(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(color),
        ),
        onPressed: onPressed,
        child: Text(
          label,
          style: const TextStyle(color: Colors.white, fontSize: 16),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  /// Widget pour les items de la Bottom Navigation Bar
  BottomNavigationBarItem _buildBottomNavItem(String imagePath) {
    return BottomNavigationBarItem(
      icon: Image.asset(imagePath, width: 30),
      activeIcon: Image.asset(imagePath, width: 35),
      label: '',
    );
  }
}
