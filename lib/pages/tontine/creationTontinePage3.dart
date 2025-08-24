import 'package:flutter/material.dart';

class creationTontinePage3 extends StatefulWidget {
  const creationTontinePage3({super.key});

  @override
  State<creationTontinePage3> createState() => _creationTontinePage3State();
}

class _creationTontinePage3State extends State<creationTontinePage3> {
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
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Image.asset("assets/image/parametre.png"),
        title: const Text(
          "CREATION D'UNE TONTINE",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        actions: [
          InkWell(
            onTap: () {

            },
            child: CircleAvatar(
              radius: 15,
              backgroundColor: Colors.red.shade700,
              child: const Icon(Icons.close,color: Colors.white,),
            ),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 10),
            const Text(
              "Chaque caisse est égale à un objectif\nfinancier à atteindre.",
              textAlign: TextAlign.start,
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 10),
            Container(
              width: MediaQuery.of(context).size.width * 0.8,
              padding: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                color: Colors.green.shade700,
                borderRadius: BorderRadius.circular(5),
              ),
              child: const Text(
                "Voici l’aperçu, revoyez attentivement les informations de la tontine que vous êtes entrain de créer avant validation.",
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 12,
                    color: Colors.white,
                    fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(
              height: 20.0,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    golfiled("Nom de la tontine", "ONG Les femmes battantes"),
                    const Padding(
                      padding: EdgeInsets.only(left: 35.0,bottom: 4,top: 4),
                      child: Text("Description de la tontine"),
                    ),
                    Center(
                      child: Container(
                        alignment: Alignment.center,
                        width: MediaQuery.of(context).size.width * 0.75,
                        padding: const EdgeInsets.only(
                            left: 30, right: 30, top: 8, bottom: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Colors.green),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Text(
                          "Ce groupe nous permet entre femmes de nous encourager dans nos activites. Nous cotisons chaque mois pour permettre a chacune de nous de realiser ses objectifs.",textAlign: TextAlign.start,
                          style: TextStyle(
                              fontSize: 10,
                              color: Colors.green,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    golfiled("Montant cible du groupe", "100000"),
                    golfiled("Montant individuel pat participant", "20000"),
                    golfiled("Nombre de participant", "5"),
                    golfiled("Cycle de vie", "chaque mois"),
                    golfiled("Date de déblocage", "chaque 25 du mois"),
                  ],
                )
              ],
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget golfiled(String label, String value) {
    return  Container(
      margin: const EdgeInsets.all(3.0),
      width: MediaQuery.of(context).size.width * 0.9,
      padding: const EdgeInsets.only(
          left: 30, right: 30, top: 8, bottom: 8),
      decoration: const BoxDecoration(
          color: Colors.white,
          border:
          Border(bottom: BorderSide(color: Colors.black12))),
      child:  Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
              padding: const EdgeInsets.all(1.0),
              child: Text(label)),
          Padding(
              padding: const EdgeInsets.all(1.0),
              child: Text(
                value,
                style: const TextStyle(color: Colors.green),
              )),
        ],
      ),
    );
  }

}
