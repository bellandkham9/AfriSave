import 'package:flutter/material.dart';

class JoindrePiece extends StatefulWidget {
  const JoindrePiece({super.key});

  @override
  State<JoindrePiece> createState() => _JoindrePieceState();
}

class _JoindrePieceState extends State<JoindrePiece> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Padding(
          padding: EdgeInsets.all(8.0),
          child: Text(
            "Joindre les Pieces",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
        backgroundColor: Colors.white,
      ),
      body: Column(
        children: [
          const SizedBox(
            height: 20,
          ),
          Container(
            width: MediaQuery.of(context).size.width * 0.98,
            height: 50,
            decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(8.0)),
                color: Color(0xFF19914B)),
            child: const Padding(
              padding: EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Icon(
                    Icons.folder_copy,
                    size: 32,
                  ),
                  SizedBox(
                    width: 20.0,
                  ),
                  Text(
                    "Modification de mon Profil",
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                const SizedBox(
                  height: 8.0,
                ),
                Padding(
                  padding: EdgeInsetsDirectional.all(8.0),
                  child: Text(
                    "Prenez une photo claire du recto de votre pièce \nd’identité officielle pour vérifier votre identité \ndans E-FinBox.",
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(
                  height: 10.0,
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 50,
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(8.0)),
                      gradient: LinearGradient(
                        colors: [Color(0xFF2E0C0C), Color(0xFF901E20)],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      )),
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      "Ajouter votre pièce d’identité (RECTO)",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 8.0,
                ),
                const Padding(
                  padding: EdgeInsetsDirectional.all(8.0),
                  child: Text(
                    "Prenez une photo claire du verso de votre pièce \nd’identité officielle pour vérifier votre identité \ndans E-FinBox.",
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(
                  height: 10.0,
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 50,
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(8.0)),
                      gradient: LinearGradient(
                        colors: [Color(0xFF2E0C0C), Color(0xFF901E20)],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      )),
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      "Ajouter votre pièce d’identité (RECTO)",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 30.0,
                ),
                Container(
                  alignment: Alignment.center,
                  width: MediaQuery.of(context).size.width,
                  height: 90,
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(8.0)),
                      gradient: LinearGradient(
                        colors: [Color(0xFF085328), Color(0xFF1A8F4C)],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      )),
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      "Ajouter une photo claire de vous tenant votre pièce d’identité officielle près de votre visage pour vérifier votre identité.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10.0,
                ),
                Container(
                  width: MediaQuery.of(context).size.width*0.5,
                  height: 50,
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(8.0)),
                      gradient: LinearGradient(
                        colors: [Color(0xFF2E0C0C), Color(0xFF901E20)],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      )),
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child:Text(
                      "Ajouter ma photo",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                  ),


                ),
                const SizedBox(
                  height: 100.0,
                ),
                Container(
                  alignment: Alignment.center,
                  width: MediaQuery.of(context).size.width*0.5,
                  height: 50,
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(8.0)),
                      color: Colors.green),
                  child: const Text(
                    "Soumettre",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Widget pour les boutons (Retrait, Dépôt, Transfert)


}
