import 'package:flutter/material.dart';

class creationCagnottePage3 extends StatefulWidget {
  const creationCagnottePage3({super.key});

  @override
  State<creationCagnottePage3> createState() => _creationCagnottePage3State();
}

class _creationCagnottePage3State extends State<creationCagnottePage3> {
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
        actions: [
          InkWell(
            onTap: () {},
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                radius: 15,
                child: Image.asset("assets/image/account.png"),
              ),
            ),
          )
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 10),
          Container(
            margin: const EdgeInsetsDirectional.only(top: 20.0),
            width: MediaQuery.of(context).size.width,
            padding: const EdgeInsetsDirectional.all(10.0),
            decoration: const BoxDecoration(
              color: Color(0xFF1A904B),
            ),
            child: Row(
              children: [
                Image.asset("assets/image/bagmoney.png"),
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    "CAGNOTTE",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.normal),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 20.0,
          ),
          CircleAvatar(
            radius: 60,
            child: Image.asset("assets/image/profil.png"),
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
                  golfiled("Titre de la cagnotte", "Décès de Royale"),
                  const Padding(
                    padding: EdgeInsets.only(left: 35.0, bottom: 4, top: 4),
                    child: Text("Description de la cagnotte"),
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
                        "Cette cagnotte est lancéée pour soutenir la famille GANTSOUA qui a perdu leur fils royale deces survenu ce 13 fevrier en France.",
                        textAlign: TextAlign.start,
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
                  golfiled("Montant minimum à cotiser", "1.000.000 Fcfa"),
                  golfiled("Montant minimum", "2000 Fcfa"),
                  golfiled("Date limite de cotisation", "10 Mars"),
                  golfiled("Bénéficiaire", "Famille GANTSOUA"),
                ],
              )
            ],
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget golfiled(String label, String value) {
    return Container(
      margin: const EdgeInsets.all(3.0),
      width: MediaQuery.of(context).size.width,
      padding: const EdgeInsets.only(left: 30, right: 30, top: 8, bottom: 8),
      decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(bottom: BorderSide(color: Colors.black12))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(padding: const EdgeInsets.all(1.0), child: Text(label)),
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
