import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'creationCaissePage2.dart';


class CreationCaissePage1 extends StatefulWidget {
  @override
  State<CreationCaissePage1> createState() => _CreationCaissePage1State();
}

class _CreationCaissePage1State extends State<CreationCaissePage1> {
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
        padding: const EdgeInsets.all(16.0),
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
                  onTap: () {

                  },
                    child: Image.asset("assets/image/home.png")
                )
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
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.green.shade700,
                borderRadius: BorderRadius.circular(5),
              ),
              child: const Text(
                "Définissez vous un objectif smart aujourd’hui et épargnez à votre rythme pour l’atteindre.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.white,fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 20),
           Container(
             width: MediaQuery.of(context).size.width*0.8,
             child: Column(
               children: [
                 _buildTextField("Nom de la caisse"),
                 _buildTextField("Objectif", hintText: "Précisez votre objectif à atteindre"),
                 _buildTextField("Montant cible de l’objectif", initialValue: "0"),
                 _buildTextField("Votre fréquence de versement", isDropdown: true),
               ],
             ),
           ),
            const SizedBox(height: 20),
         /*   SizedBox(
              width: 200,
              child: ElevatedButton(
                onPressed: () =>  _pageController.animateToPage(
                  _currentPage+1,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade700,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                ),
                child: const Text("Suivant", style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
            const SizedBox(height: 20),*/

          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, {String hintText = "", String initialValue = "", bool isDropdown = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.normal)),
          const SizedBox(height: 5),
          isDropdown
              ? Container(
            width: 500,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.green),
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: "Hebdomadaire",
                onChanged: (String? newValue) {},
                items: ["Hebdomadaire", "Mensuel", "Annuel"]
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
              ),
            ),
          )
              : TextFormField(
            initialValue: initialValue,
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: TextStyle(color: Colors.green.shade200),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: Colors.green),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }


}
