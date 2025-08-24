import 'package:flutter/material.dart';
import 'package:source_code/pages/portefeuil/retraitPage2.dart';

class retraitPage1 extends StatefulWidget {
  const retraitPage1({super.key});

  @override
  State<retraitPage1> createState() => _retraitPage1State();
}

class _retraitPage1State extends State<retraitPage1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.white,
      body:Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 30.0,),
                Padding(
                  padding: const EdgeInsets.only(top: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "PROCESSUS DE RETRAIT DE FONDS",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                      IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const retraitPage2()),
                            );
                          },
                          icon: const CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.green,
                            child: Icon(
                              Icons.arrow_forward,
                              color: Colors.white,
                            ),
                          ))
                    ],
                  ),
                ),
                const SizedBox(
                  height: 30,
                ),
                Container(
                  color: Colors.green.shade700,
                  width: double.infinity,
                  child: const Padding(
                    padding: EdgeInsets.all(15.0),
                    child: Text(
                      "Vous êtes sur le point de retirer\nde l’argent de votre portefeuille",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.all(15.0),
                  child: Text(
                    "Mais avant tous, Veuillez entrer votre code \nPIN pour nous rassurer que cest bien \nvous-même le proprietaire qui initiez cela.",
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(
                  height: 2.0,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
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
                    SizedBox(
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
                Expanded(
                  // Ajout pour éviter le problème de hauteur
                  child: Container(
                    width: MediaQuery.of(context).size.width*0.7,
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
                  )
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
                    )),
                const SizedBox(
                  height: 20.0,
                ),
              ],
            ),
          ),
    );
  }
}
