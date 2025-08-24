import 'package:flutter/material.dart';

import 'creationCaissePage1.dart';
import 'creationCaissePage3.dart';


class CreationCaissePage2 extends StatefulWidget {
  const CreationCaissePage2({super.key});

  @override
  State<CreationCaissePage2> createState() => _CreationCaissePage2State();
}

class _CreationCaissePage2State extends State<CreationCaissePage2> {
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
              padding: const EdgeInsets.only(left: 30,right: 30,top: 10,bottom: 10),
              decoration: BoxDecoration(
                color: Colors.green.shade700,
                borderRadius: BorderRadius.circular(5),
              ),
              child: const Text(
                "Définissez une condition de deblocage des \nfonds liés à cet objectif d’épargne", textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: Colors.white,fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 25.0,),
            const Padding(padding: EdgeInsets.all(8.0),child: Text("Débloquer en fonction :",textAlign: TextAlign.center, style: TextStyle(color: Colors.black, fontSize: 14)),),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.7,
                child: ElevatedButton(
                  onPressed: () => _toggleSelection(0),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isSelected[0] ? Colors.green.shade700 : Colors.white38,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 4),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "du montant cible de l’objectif prédéfini",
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
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.7,
                child: ElevatedButton(
                  onPressed: () => _toggleSelection(1),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isSelected[1] ? Colors.green.shade700 : Colors.white38,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 4),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "de la date à definir",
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
            const SizedBox(height: 20),
            Container(
              width: MediaQuery.of(context).size.width*0.8,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.green),
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child:Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  keyboardType: TextInputType.datetime,
                  decoration: InputDecoration(
                    hintText: "Définissez une date limite pour le déblocage",

                    prefixIcon: const Icon(Icons.calendar_month),
                    hintStyle: TextStyle(color: Colors.green.shade200,fontSize: 12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Colors.green),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 60),
       /*    Row(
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
                   child: const Text("Précédent", style: TextStyle(color: Colors.white, fontSize: 16)),
                 ),
               ),
               const SizedBox(width: 20,),
               SizedBox(
                 width: 130,
                 child: ElevatedButton(
                   onPressed: () => _pageController.animateToPage(
    _currentPage,
    duration: const Duration(milliseconds: 300),
    curve: Curves.easeInOut,
    ),
                   style: ElevatedButton.styleFrom(
                     backgroundColor: Colors.green.shade700,
                     shape: RoundedRectangleBorder(
                       borderRadius: BorderRadius.circular(8),
                     ),
                     padding: const EdgeInsets.symmetric(vertical: 4),
                   ),
                   child: const Text("Suivant", style: TextStyle(color: Colors.white, fontSize: 16)),
                 ),
               ),
             ],
           ),
            const SizedBox(height: 40),
            _buildStepIndicator(),
            const SizedBox(height: 20),*/
          ],
        ),
      ),
    );
  }

}
