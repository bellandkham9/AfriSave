import 'package:flutter/material.dart';

import 'connexionPage.dart';

class reussiPage extends StatefulWidget {
  const reussiPage({super.key});

  @override
  State<reussiPage> createState() => _reussiPageState();
}

class _reussiPageState extends State<reussiPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Align(
        alignment: Alignment.center,
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(padding: EdgeInsets.all(8.0),child: Image.asset("assets/image/greenchek.png"),),
              SizedBox(height: 20.0,),
              const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Text(
                        "Felicitations et bienvenu(e) parmi",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "nous Bertrand Michel KAYA!!!",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  )),
              const Padding(
                  padding: EdgeInsets.all(50.0),
                  child: Column(
                    children: [
                      Text(
                        "Votre compte E-FinBox a été créé avec succès, vous pouvez à présent démarrer votre aventure d’épargne en créant votre tout premier objectif.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 14, fontWeight: FontWeight.normal),
                      ),
                    ],
                  )),
              Container(
                width: MediaQuery.of(context).size.width * 0.4,
                margin: const EdgeInsets.only(bottom: 8.0),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const connexionPage()),
                    );
                  },
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all(Colors.green.shade700),
                    shape: WidgetStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                  ),
                  child: Text(
                    "Suivant",
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
