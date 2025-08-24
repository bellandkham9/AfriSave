import 'package:flutter/material.dart';
import 'package:source_code/pages/acceuil/creationCaissePage2.dart';
import 'package:source_code/pages/acceuil/felicitationPage.dart';

class CreationCaissePage3 extends StatefulWidget {
  const CreationCaissePage3({super.key});

  @override
  State<CreationCaissePage3> createState() => _CreationCaissePage3State();
}

class _CreationCaissePage3State extends State<CreationCaissePage3> {
  List<bool> isSelected = [false, false];

  void _toggleSelection(int index) {
    setState(() {
      for (int i = 0; i < isSelected.length; i++) {
        isSelected[i] = (i == index);
      }
    });
  }

  PageController _pageController = PageController();
  int _currentPage = 0;
  void _onPageChanged(int index) {
    setState(() {
      _currentPage = index;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(width: 40),
                const Text(
                  "CREATION DE CAISSE",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 40),
                InkWell(
                    onTap: () {}, child: Image.asset("assets/image/home.png"))
              ],
            ),
            const SizedBox(height: 10),
            const Text(
              "Chaque caisse est égale à un objectif\nfinancier à atteindre.",
              textAlign: TextAlign.start,
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 10),
            Container(
              width: MediaQuery.of(context).size.width * 0.8,
              padding: const EdgeInsets.only(
                  left: 30, right: 30, top: 10, bottom: 10),
              decoration: BoxDecoration(
                color: Colors.green.shade700,
                borderRadius: BorderRadius.circular(5),
              ),
              child: const Text(
                "Voici l’aperçu, revoyez attentivement les informations de la caisse que vous êtes entrain de créer avant validation.",
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 12,
                    color: Colors.white,
                    fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(
              height: 25.0,
            ),
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text("Débloquer en fonction :",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black, fontSize: 14)),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(4.0),
                      child: Text("Objectif"),
                    ),
                    Container(
                      width: MediaQuery.of(context).size.width * 0.8,
                      padding: const EdgeInsets.only(
                          left: 30, right: 30, top: 8, bottom: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.green),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Text(
                        "Objectif Acheter un nouvel ordinateur DELL Precision M4800 dans les 6 prochains mois.",
                        textAlign: TextAlign.start,
                        style: TextStyle(
                            fontSize: 10,
                            color: Colors.green,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    golfiled("Montant cible de l’objectif", "450.000 Fcfa"),
                    golfiled("fréquence de versement", "Hebdomadaire"),
                    golfiled("Date de déblocage", "05/08/2025"),
                  ],
                )
              ],
            ),
           /* const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  width: 130,
                  child: ElevatedButton(
                    onPressed: () => _pageController.animateToPage(
                      _currentPage,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade700,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 4),
                    ),
                    child: const Text("Précédent",
                        style: TextStyle(color: Colors.white, fontSize: 16)),
                  ),
                ),
                const SizedBox(
                  width: 20,
                ),
                SizedBox(
                  width: 130,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const felicitationPage()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.shade700,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 4),
                    ),
                    child: const Text("Suivant",
                        style: TextStyle(color: Colors.white, fontSize: 16)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),*/
            //_buildStepIndicator(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget golfiled(String label, String value) {
    return  Container(
      margin: EdgeInsets.all(8.0),
      width: MediaQuery.of(context).size.width * 0.8,
      padding: const EdgeInsets.only(
          left: 30, right: 30, top: 8, bottom: 8),
      decoration: BoxDecoration(
          color: Colors.white,
          border:
          Border(bottom: BorderSide(color: Colors.black12))),
      child:  Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
              padding: EdgeInsets.all(1.0),
              child: Text(label)),
          Padding(
              padding: EdgeInsets.all(1.0),
              child: Text(
                value,
                style: TextStyle(color: Colors.green),
              )),
        ],
      ),
    );
  }


}
