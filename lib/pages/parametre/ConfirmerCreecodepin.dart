import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ConfirmerCreeCodePin extends StatefulWidget {
  const ConfirmerCreeCodePin({super.key});

  @override
  State<ConfirmerCreeCodePin> createState() => _ConfirmerCreeCodePinState();
}

class _ConfirmerCreeCodePinState extends State<ConfirmerCreeCodePin> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Creer Code Pin"),
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                  decoration: BoxDecoration(
                      color: Colors.green.shade700,
                      borderRadius: BorderRadius.circular(8.0)),
                  width: MediaQuery.of(context).size.width * 0.95,
                  height: 50,
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(Icons.lock),
                        Text(
                          "Confirmer le code PIN de sécurité",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold),
                        )
                      ],
                    ),
                  )),
              SizedBox(
                height: 30.0,
              ),
              const Padding(
                padding: EdgeInsets.all(12.0),
                child: Text(
                  "Confirmer le code PIN que vous avez entré",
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildButton(
                    "Retour",
                    Colors.red.shade800,
                  ),
                  _buildButton("Valider", Colors.green.shade700),
                ],
              ),
              Expanded(
                // Ajout pour éviter le problème de hauteur
                child: Padding(
                  padding: const EdgeInsets.all(60.0),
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
            ],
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
            width: MediaQuery.of(context).size.width * 0.8,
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
                          child: Icon(
                            Icons.close,
                            color: Colors.white,
                          )),
                    ),
                  ],
                ),
                Spacer(),
                Image.asset("assets/image/greenchek.png"),
                const SizedBox(
                  height: 10.0,
                ),
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    "Votre code PIN a 04 chiffre a été créé avec succès. Ne communiquez surtout pas votre code PIN à d’autres personnes. Ce code doit rester confidentiel et personnel à vous seul.",
                    textAlign: TextAlign.center,
                  ),
                ),
                Spacer(),
              ],
            ),
          ),
        );
      },
    );
  }
}
