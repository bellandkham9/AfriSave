import 'package:flutter/material.dart';
import 'package:source_code/pages/epargne/caisse.dart';

class epargne extends StatefulWidget {
  const epargne({super.key});

  @override
  State<epargne> createState() => _epargneState();
}

class _epargneState extends State<epargne> {
  int _selectedIndex = 0;
  bool _obscureText = true;
  String text = "1258555";
  bool isToggled = false; // État du toggle
  bool voirPlus = false;

  bool enCourt = false;
  bool termine = false;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  List<bool> isSelected = [false, false];

  void _toggleSelection(int index) {
    setState(() {
      for (int i = 0; i < isSelected.length; i++) {
        isSelected[i] = (i == index);
      }
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    enCourt = true;
    termine = false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          "Mes économies",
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
                                "Epargne total",
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                  fontSize: 18,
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

            Container(
              width: MediaQuery.of(context).size.width * 0.9,
              height: 40,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30.0),
                  border: Border.all(color: Colors.green.shade200),
                  color: Colors.white),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 25.0),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                    width: MediaQuery.of(context).size.width * 0.44,
                    child: ElevatedButton(
                      onPressed: () {
                        _toggleSelection(0);

                        setState(() {
                          enCourt = true;
                          termine = false;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isSelected[0]
                            ? Colors.green.shade700
                            : Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 4),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Text(
                          "Objectifs en cours...",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: isSelected[0] ? Colors.white : Colors.black,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                    width: MediaQuery.of(context).size.width * 0.44,
                    child: ElevatedButton(
                      onPressed: () {
                        _toggleSelection(1);

                        setState(() {
                          enCourt = false;
                          termine = true;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isSelected[1]
                            ? Colors.green.shade700
                            : Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 4),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Text(
                          "Objectifs terminés",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: isSelected[1] ? Colors.white : Colors.black,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20.0),

            // Historique des transactions
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  InkWell(
                    onTap: () {
                      setState(() {
                        voirPlus = !voirPlus;
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(right: 10.0),
                      child: Text(
                        "Voir tout",
                        style: TextStyle(color: Colors.green.shade900),
                      ),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 20), // Liste des transactions
            voirPlus
                ? enCourt
                    ? Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: ListView.builder(
                            itemCount: 8,
                            itemBuilder: (context, index) {
                              return Card(
                                color: Colors.white,
                                margin: const EdgeInsets.symmetric(vertical: 4),
                                child: ListTile(
                                  title: const Text(
                                    "Dépot - Achat nouveau PC",
                                    style: TextStyle(fontSize: 14),
                                  ),
                                  leading: Image.asset(
                                    "assets/image/greenchek.png",
                                    width: 30,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      )
                    : Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: ListView.builder(
                            itemCount: 5,
                            itemBuilder: (context, index) {
                              return const Card(
                                color: Colors.white,
                                margin: EdgeInsets.symmetric(vertical: 4),
                                child: ListTile(
                                  title: Text(
                                    "Dépot - Achat terminé",
                                    style: TextStyle(fontSize: 14),
                                  ),
                                  leading: CircleAvatar(),
                                ),
                              );
                            },
                          ),
                        ),
                      )
                : const SizedBox(),

            const SizedBox(height: 30,),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30.0),
              ),
              width: MediaQuery.of(context).size.width * 0.8,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => caisse(),));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade700,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 4),
                ),
                child:  Padding(
                  padding: EdgeInsets.all(4.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset("assets/image/add.png"),
                      SizedBox(width: 10,),
                      const Text(
                        "Créer un nouveau objectif",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30,),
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


  /// Widget pour les items de la Bottom Navigation Bar
  BottomNavigationBarItem _buildBottomNavItem(String imagePath) {
    return BottomNavigationBarItem(
      icon: Image.asset(imagePath, width: 30),
      activeIcon: Image.asset(imagePath, width: 35),
      label: '',
    );
  }


}
