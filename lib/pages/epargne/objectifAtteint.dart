import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';

class ObjectifAtteint extends StatefulWidget {
  const ObjectifAtteint({super.key});

  @override
  State<ObjectifAtteint> createState() => _ObjectifAtteintState();
}

class _ObjectifAtteintState extends State<ObjectifAtteint> {
  int _selectedIndex = 0;
  bool _obscureText = true;
  String text = "1258555";
  late ConfettiController _confettiController;
  bool voirPlus = false;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 3));

    // Lancer automatiquement les confettis après le chargement de la page
    Future.delayed(const Duration(milliseconds: 500), () {
      _confettiController.play();
    });
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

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
      body: Stack(
        children: [
          Container(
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
                              _buildButton("Retrait", Colors.red.shade800, () {}),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20.0),

                // Image de célébration
                Image.asset("assets/image/celebration.png"),
                const SizedBox(height: 45.0),

                // Message de félicitations
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.0),
                  child: Column(
                    children: [
                      Text(
                        "Toutes nos félicitations Bertrand Michel KAYA,",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.black, fontSize: 14),
                      ),
                      SizedBox(height: 8.0),
                      Text(
                        "Vous avez atteint votre objectif d’épargne d’une "
                            "somme de 35000 Fcfa dans le temps prédéfini.\n\n"
                            "Heureux de vous rappeler que vous avez réussi à "
                            "sécuriser cette somme comme prévu pour gérer "
                            "vos frais de scolarité. Veuillez retirer vos fonds et "
                            "gérer votre scolarité pour finaliser votre objectif.",
                        style: TextStyle(color: Colors.black, fontSize: 14),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10.0),
              ],
            ),
          ),

          // Confettis 🎉
          Align(
            alignment: Alignment.topCenter,
            child: _buildConfetti(),
          ),
        ],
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

  /// Widget pour les confettis 🎉
  Widget _buildConfetti() {
    return ConfettiWidget(
      confettiController: _confettiController,
      blastDirectionality: BlastDirectionality.explosive,
      emissionFrequency: 0.05,
      numberOfParticles: 30,
      colors: const [Colors.green, Colors.blue, Colors.orange, Colors.pink],
    );
  }

  /// Widget pour les boutons (Retrait, Dépôt, Transfert)
  Widget _buildButton(String label, Color color, VoidCallback onPressed) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.3,
      child: ElevatedButton(
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.all(color),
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
