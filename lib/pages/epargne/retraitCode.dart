import 'package:flutter/material.dart';

class retraitCode extends StatefulWidget {
  const retraitCode({super.key});

  @override
  State<retraitCode> createState() => _retraitCodeState();
}

class _retraitCodeState extends State<retraitCode> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(
                  height: 25.0,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "PROCESSUS DE RETRAIT D’ARGENT",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    IconButton(
                      onPressed: () {
                        Navigator.of(context).pop(); // Ferme le popup
                      },
                      icon: const CircleAvatar(
                          backgroundColor: Colors.red,
                          radius: 12,
                          child: Icon(
                            Icons.close,
                            color: Colors.white,
                          )),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.green.shade700,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.only(
                        right: 30.0, left: 30.0, top: 2.0, bottom: 2.0),
                    child: Text(
                      "Récapitulatif de la transaction",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 14,
                          color: Colors.white,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.all(12.0),
                  child: Text(
                    "Vous êtes sur le point de rétirer les fond \nde votre objectif des frais de scolarité qui\n s’elevent à 35000Fcfa .",
                    textAlign: TextAlign.center,
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.all(12.0),
                  child: Text(
                    "Veuillez entrer votre code pin, puis \nconfirmer le retrait.",textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(
                  height: 10.0,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 20,
                      height: 30,
                      margin: const EdgeInsets.all(2.0),
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: Colors.black, // Change color as needed
                            width: 4.0, // Thickness of the bottom border
                          ),
                        ),
                      ), // Centers the text both horizontally and vertically
                      child: const Text(
                        "",
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Container(
                      width: 20,
                      height: 30,
                      margin: EdgeInsets.all(2.0),
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: Colors.black, // Change color as needed
                            width: 4.0, // Thickness of the bottom border
                          ),
                        ),
                      ), // Centers the text both horizontally and vertically
                      child: const Text(
                        "",
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(
                      width: 30.0,
                    ),
                    Container(
                      width: 20,
                      height: 30,
                      margin: const EdgeInsets.all(2.0),
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: Colors.black, // Change color as needed
                            width: 4.0, // Thickness of the bottom border
                          ),
                        ),
                      ), // Centers the text both horizontally and vertically
                      child: const Text(
                        "",
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Container(
                      width: 20,
                      height: 30,
                      margin: const EdgeInsets.all(2.0),
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: Colors.black, // Change color as needed
                            width: 4.0, // Thickness of the bottom border
                          ),
                        ),
                      ), // Centers the text both horizontally and vertically
                      child: const Text(
                        "",
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 8.0,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildButton1("Annuler", Colors.red.shade800),
                    _buildButton2("Confirmer", Colors.green.shade700),
                  ],
                ),
                Expanded(
                  // Ajout pour éviter le problème de hauteur
                  child: Container(
                    width: MediaQuery.of(context).size.width*0.6,
                    child: GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3, // Nombre de colonnes
                        crossAxisSpacing: 10, // Espacement horizontal
                        mainAxisSpacing: 10, // Espacement vertical
                        childAspectRatio: 1, // Ratio largeur/hauteur des items
                      ),
                      itemCount: 12, // Nombre total d'éléments
                      itemBuilder: (context, index) {
                        return Container(
                          width: 500,
                          decoration: BoxDecoration(
                              color: const Color(0xFFEBEBEB),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.grey)),
                          child: Center(
                              child: (index + 1) == 10
                                  ? const Text(
                                      "*",
                                      style: TextStyle(
                                          fontSize: 48,
                                          color: Colors.black54,
                                          fontWeight: FontWeight.bold),
                                    )
                                  : (index + 1) == 11
                                      ? const Text(
                                          "0",
                                          style: TextStyle(
                                              fontSize: 48,
                                              color: Colors.black54,
                                              fontWeight: FontWeight.bold),
                                        )
                                      : (index + 1) == 12
                                          ? const Text(
                                              "#",
                                              style: TextStyle(
                                                  fontSize: 48,
                                                  color: Colors.black54,
                                                  fontWeight: FontWeight.bold),
                                            )
                                          : Text(
                                              "${index + 1}",
                                              style: const TextStyle(
                                                  fontSize: 48,
                                                  color: Colors.black54,
                                                  fontWeight: FontWeight.bold),
                                            )),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                InkWell(
                    onTap: () {},
                    child: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        "Avaz-vous oublié votre code pin?",
                        style: TextStyle(color: Colors.green),
                      ),
                    ))
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildButton1(String text, Color color) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.3,
      margin: const EdgeInsets.only(bottom: 8.0),
      child: ElevatedButton(
        onPressed: () {
          Navigator.pop(context);
        },
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(color),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
          ),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white, fontSize: 16),
        ),
      ),
    );
  }
  Widget _buildButton2(String text, Color color) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.3,
      margin: const EdgeInsets.only(bottom: 8.0),
      child: ElevatedButton(
        onPressed: () {
          showReceptionDialog(context);
        },
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(color),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
          ),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white, fontSize: 16),
        ),
      ),
    );
  }


  void showReceptionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(

          backgroundColor: Colors.white,
          content: Container(
            color: Colors.white,
            width: MediaQuery.of(context).size.width*0.8,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.of(context).pop(); // Ferme le popup
                      },
                      icon: const CircleAvatar(
                          backgroundColor: Colors.red,
                          radius: 15,
                          child: Icon(Icons.close,color: Colors.white,)),
                    ),
                  ],
                ),
                Spacer(),
                Image.asset("assets/image/aplause.png"),

                const SizedBox(height: 10.0,),
                const Padding(padding: EdgeInsets.all(8.0),child: Text("Bravo Bertrand Michel KAYA! vous avez rétiré les fonds de votre objectif des frais de scolarité. Ces fonds ont été directement été transferé dans votre dans votre portefeuille E-FinBox.",textAlign: TextAlign.center,),),
                SizedBox(height: 8.0,),
                const Padding(padding: EdgeInsets.all(8.0),child: Text("E-FinBox vous remercie de votre fidélité et de votre engagement pour vos objectifs. A nous revoir pour le prochain objectif à atteindre.",textAlign: TextAlign.center,),),
                SizedBox(height: 30.0,),
                _buildButton1("Suivant", Colors.green.shade700),
                Spacer(),
                Image.asset("assets/image/headUp.png"),


              ],
            ),
          ),
        );
      },
    );
  }


}
