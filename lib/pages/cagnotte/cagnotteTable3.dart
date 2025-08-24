import 'package:flutter/material.dart';

class CagnotteTable3 extends StatefulWidget {
  const CagnotteTable3({super.key});

  @override
  State<CagnotteTable3> createState() => _CagnotteTable3State();
}

class _CagnotteTable3State extends State<CagnotteTable3> {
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
            "COMMENTAIRES",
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
              return Container(
                margin: const EdgeInsetsDirectional.all(8.0),
                width: MediaQuery.of(context).size.width*0.7,
                height: 100,
                decoration: BoxDecoration(
                    color: Colors.green.shade100,
                    borderRadius: BorderRadius.circular(8.0)
                ),
                child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text("On va bavarder ici"),
                ),
              );
            },
          ),
        ),
      ],

    );
  }
}


