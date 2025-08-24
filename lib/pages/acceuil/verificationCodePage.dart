import 'package:flutter/material.dart';

import 'reussiPage.dart';

class VerificationCodePage extends StatefulWidget {
  const VerificationCodePage({super.key});

  @override
  State<VerificationCodePage> createState() => _VerificationCodePageState();
}

class _VerificationCodePageState extends State<VerificationCodePage> {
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
                Padding(
                  padding: const EdgeInsets.only(top: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(
                          onPressed: () {},
                          icon: const CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.red,
                            child: Icon(
                              Icons.close,
                              color: Colors.white,
                            ),
                          ))
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.all(12.0),
                  child: Text(
                    "Veuillez saisir le code que nous avoons envoyé sur le numero 6 50 00 74 13 pour valider votre inscription.",
                    textAlign: TextAlign.center,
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
                const SizedBox(height: 12.0,),
                
                InkWell(
                  onTap: () {

                  },
                    child: const Padding(padding: EdgeInsets.all(8.0),child: Text("Avaz-vous oublié votre code pin?",style: TextStyle(color: Colors.green),),))
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildButton(String text, Color color) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.3,
      margin: const EdgeInsets.only(bottom: 8.0),
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => const reussiPage()),
          );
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
}
