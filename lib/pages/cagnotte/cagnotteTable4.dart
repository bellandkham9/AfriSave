import 'package:flutter/material.dart';

class CagnotteTable4 extends StatefulWidget {
  const CagnotteTable4({super.key});

  @override
  State<CagnotteTable4> createState() => _CagnotteTable4State();
}

class _CagnotteTable4State extends State<CagnotteTable4> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: MediaQuery.of(context).size.width,
          height: 100,
          alignment: Alignment.center,
          color: Colors.green.shade800,
          padding: const EdgeInsets.all(8.0),
          child: const Text(
            "LISTE DES PARTICIPANTS",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 10), // Ajout d'un espace entre les éléments
        Expanded( // Ajout pour éviter l'erreur de hauteur avec ListView
          child: ListView.builder(
            itemCount: 8,
            physics: const BouncingScrollPhysics(), // Amélioration UX du scroll
            itemBuilder: (context, index) {
              return Card(
                color: Colors.white,
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  title: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Francine KWPANG a effectué un",
                        style: TextStyle(fontSize: 10),
                      ),
                      SizedBox(height: 4), // Ajout d'un espace
                      Row(
                        children: [
                          Text(
                            "versement de",
                            style: TextStyle(fontSize: 10, color: Colors.black),
                          ),
                          SizedBox(width: 8.0),
                          Text(
                            "+5000 FCFA",
                            style: TextStyle(fontSize: 10, color: Colors.green),
                          ),
                        ],
                      ),
                    ],
                  ),
                  leading: Image.asset("assets/image/sendmail.png"),
                  trailing: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '1-10-2024',
                        style: TextStyle(color: Colors.green, fontSize: 10),
                      ),
                      Text(
                        "11:52 am",
                        style: TextStyle(color: Colors.black, fontSize: 10),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],

    );
  }
}
