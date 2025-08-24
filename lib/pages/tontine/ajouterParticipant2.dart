import 'package:flutter/material.dart';

import 'contenuTontine.dart';

class ajouterParticipant2 extends StatefulWidget {
  const ajouterParticipant2({super.key});

  @override
  State<ajouterParticipant2> createState() => _ajouterParticipant2State();
}

class _ajouterParticipant2State extends State<ajouterParticipant2> {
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
  int? selectedNumber1;
  int? selectedNumber2;
  int? selectedNumber3;

  final List<int> numbers = List.generate(10, (index) => index + 1); // Numbers from 1 to 10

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
          "ONG les femmes battantes",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.green.shade200),
                  borderRadius: BorderRadius.circular(32)),
              child: Padding(
                padding: const EdgeInsets.all(2.0),
                child: IconButton(
                  onPressed: () {},
                  icon: Image.asset("assets/image/account.png"),
                ),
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
                          Image.asset("assets/image/collaborate.png"),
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
                          "Ajouter participant",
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
                          "Définir l'ordre",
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
                child: Column(
                  children: [
                    Expanded( // Permet à ListView de prendre l'espace disponible
                      child: ListView.builder(
                        shrinkWrap: true, // Évite l'erreur d'affichage
                         // Désactive le scroll du ListView
                        itemCount: 8,
                        itemBuilder: (context, index) {
                          return Card(
                            color: Colors.white,
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            child: ListTile(
                              title: const Text(
                                "Mr Michel",
                                style: TextStyle(fontSize: 14),
                              ),
                              leading: Image.asset(
                                "assets/image/profil.png",
                                width: 30,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 15.0), // Espacement avant le champ de texte
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15.0),
                        border: Border.all(color: Colors.green.shade200),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              keyboardType: TextInputType.text,
                              decoration: const InputDecoration(
                                contentPadding: EdgeInsets.symmetric(
                                  vertical: 12.0,
                                  horizontal: 12.0,
                                ),
                                border: InputBorder.none,
                                hintText: 'Entrez le Pseudo E-FinBox du participant',
                                hintStyle: TextStyle(fontSize: 12, color: Colors.green),
                                prefixIcon: Icon(
                                  Icons.alternate_email,
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          InkWell(
                            onTap: () {
                              print("code qr actionné!");
                            },
                            child: const Icon(
                              Icons.qr_code_2,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30.0),
                      ),
                      width: MediaQuery.of(context).size.width * 0.4,
                      child: ElevatedButton(
                        onPressed: () {

                          Navigator.push(context, MaterialPageRoute(builder: (context) => ContenuTontine(),));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green.shade700,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 4),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.all(4.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Ajouter",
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

                    SizedBox(height: 20.0,),
                  ],
                ),
              ),
            )

                : Expanded(
                        child: Column(
                          children: [
                            Expanded( // Permet à ListView de prendre l'espace disponible
                              child: ListView.builder(
                                shrinkWrap: true, // Évite l'erreur d'affichage
                                // Désactive le scroll du ListView
                                itemCount: 8,
                                itemBuilder: (context, index) {
                                  return Card(
                                    color: Colors.white,
                                    margin: const EdgeInsets.symmetric(vertical: 4),
                                    child: ListTile(
                                      title: const Text(
                                        "Mr Michel",
                                        style: TextStyle(fontSize: 14),
                                      ),
                                      leading: Image.asset(
                                        "assets/image/profil.png",
                                        width: 30,
                                      ),
                                      trailing:  buildDropdown(selectedNumber3, (value) {
                                        setState(() {
                                          selectedNumber3 = value;
                                        });
                                      }),
                                    ),
                                  );
                                },
                              ),
                            ),

                            const SizedBox(
                              height: 30,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30.0),
                              ),
                              width: MediaQuery.of(context).size.width * 0.4,
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green.shade700,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  padding: const EdgeInsets.symmetric(vertical: 4),
                                ),
                                child: const Padding(
                                  padding: EdgeInsets.all(4.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Valider",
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

                            SizedBox(height: 20.0,),
                          ],
                        ),
                      )
                : const SizedBox(),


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


  Widget buildDropdown(int? selectedValue, Function(int?) onChanged) {
    return DropdownButton<int>(
      value: selectedValue,
      isExpanded: false,
      items: numbers.map((int number) {
        return DropdownMenuItem<int>(
          value: number,
          child: Text(number.toString()),
        );
      }).toList(),
      onChanged: onChanged,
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
