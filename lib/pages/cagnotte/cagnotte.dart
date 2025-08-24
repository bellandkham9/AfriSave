import 'package:flutter/material.dart';

import 'creationCagnotte.dart';

class cagnotte extends StatefulWidget {
  const cagnotte({super.key});

  @override
  State<cagnotte> createState() => _cagnotteState();
}

class _cagnotteState extends State<cagnotte> {
  int _selectedIndex = 0;
  bool _obscureText = true;
  String text = "1258555";
  bool voirPlus = false;
  bool isAdmin = true;
  bool evolu = true;
  bool histo = false;
  bool cotis = true;
  bool part1 = false;
  bool clicked = true;
  List<bool> isSelected = [true, false,];

  void _toggleSelection(int index) {
    setState(() {
      isSelected = List.generate(isSelected.length, (i) => i == index);

      if (isSelected.indexOf(true) == 0) {
        evolu=true;
      }
      if (isSelected.indexOf(true) == 1) {
        evolu=false;
      }

    });
  }

  int? selectedNumber1;
  int? selectedNumber2;
  int? selectedNumber3;

  final List<int> numbers = List.generate(10, (index) => index + 1);

  List<bool> clickedList = List.generate(4, (index) => false);
  List<bool> isAdminList = [true, false, true, false]; // Simule les rôles admin

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              backgroundColor: Colors.white,
              radius: 21,
              child: IconButton(
                onPressed: () {},
                icon: Image.asset("assets/image/account.png"),
              ),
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
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.18,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Color(0xFF082D18), Color(0xFF198E4B)],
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
                                "Montant actuel",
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
                                    icon: Icon(_obscureText
                                        ? Icons.visibility_off
                                        : Icons.visibility),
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
                          Image.asset("assets/image/collaborate.png"),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10.0),

            // Boutons Evolution / Historique
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ToggleButtons(
                    borderRadius: BorderRadius.circular(30.0),
                    isSelected: isSelected,
                    selectedColor: Colors.white,
                    fillColor: isSelected.indexOf(true) == 0? Colors.green.shade700:Colors.red.shade700,
                    color: Colors.black,
                    onPressed: _toggleSelection,
                    children: const [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.0),
                        child: Text("En cours"),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.0),
                        child: Text("Terminées"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: voirPlus
                  ? evolu
                  ? Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                    width: MediaQuery.of(context).size.width * 0.8,
                    child: ElevatedButton(
                      onPressed: () {
Navigator.push(context, MaterialPageRoute(builder: (context) => const creationCagnotte(),));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green.shade700,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 4),
                      ),
                      child:  Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset("assets/image/add.png",width: 24,),
                            const SizedBox(width: 10,),
                            const Text(
                              "Initier une nouvelle cagnotte",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10.0,),
                  Expanded(
                    child: ListView.builder(
                      itemCount: 8,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Container(
                            width: 500,
                            height: 65,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius:
                              BorderRadius.circular(8.0),
                              border: Border.all(color: Colors.green)
                            ),
                            child: const Padding(
                              padding:
                              EdgeInsets.all(4.0),
                              child: Padding(
                                padding:
                                EdgeInsets.all(4.0),
                                child: Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment
                                        .spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          CircleAvatar(
                                            radius: 30,
                                          ),
                                          SizedBox(
                                              width: 8),
                                          Text(
                                            "Mariage de Michel K",
                                            style: TextStyle(
                                                color: Colors
                                                    .black),
                                          ),
                                        ],
                                      ),

                                    ]),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              )
                  : Padding(
                padding: const EdgeInsets.all(4.0),
                child: ListView.builder(
                  itemCount: 8,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Container(
                        width: 500,
                        height: 65,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius:
                            BorderRadius.circular(8.0),
                            border: Border.all(color: Colors.green)
                        ),
                        child: const Padding(
                          padding:
                          EdgeInsets.all(4.0),
                          child: Padding(
                            padding:
                            EdgeInsets.all(4.0),
                            child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment
                                    .spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 30,
                                      ),
                                      SizedBox(
                                          width: 8),
                                      Text(
                                        "Chorale shalom",
                                        style: TextStyle(
                                            color: Colors
                                                .black),
                                      ),
                                    ],
                                  ),

                                ]),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              )
                  : const SizedBox.shrink(),
            ),
// Bouton Voir tout
            TextButton(
              onPressed: () {
                setState(() {
                  voirPlus = !voirPlus;
                });
              },
              child: Text(
                voirPlus ? "Voir moins" : "Voir tout",
                style: TextStyle(color: Colors.green.shade900),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
      backgroundColor: Colors.white,
      currentIndex: _selectedIndex,
      onTap: (value) {

      },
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
