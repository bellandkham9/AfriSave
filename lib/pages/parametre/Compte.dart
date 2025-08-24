import 'package:flutter/material.dart';
import 'package:source_code/pages/parametre/ModifierCompte.dart';

import 'JoindrePiece.dart';

class Compte extends StatefulWidget {
  const Compte({super.key});

  @override
  State<Compte> createState() => _CompteState();
}

class _CompteState extends State<Compte> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: const Padding(
          padding: EdgeInsets.all(8.0),
          child: Text(
            "Mon compte",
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
          SizedBox(
            width: MediaQuery.of(context).size.width,
            child: const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                "Enregistrer vos informations personnelles étape par étape afin de compléter votre identification et de sécuriser votre compte.",
                textAlign: TextAlign.center,
                style:
                    TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [

                const SizedBox(
                  height: 25.0,
                ),
                _buildButton(Icons.perm_identity, "Modifier votre profil",
                    Colors.grey.shade200, () {

                  Navigator.push(context, MaterialPageRoute(builder: (context) => Modifiercompte(),));
                    }),
                const SizedBox(
                  height: 4.0,
                ),
                _buildButton(Icons.account_balance_wallet, "Ajouter votre piece d'identité",
                    Colors.grey.shade200, () {

                      Navigator.push(context, MaterialPageRoute(builder: (context) => JoindrePiece(),));
                    }),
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
                const SizedBox(
                  height: 30.0,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Widget pour les boutons (Retrait, Dépôt, Transfert)
  Widget _buildButton(
      IconData icon, String label, Color color, VoidCallback onPressed) {
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(0.0)),
      width: MediaQuery.of(context).size.width * 0.95,
      child: ElevatedButton(
        style: ButtonStyle(
          elevation: const WidgetStatePropertyAll(0.0),
          backgroundColor: WidgetStateProperty.all(color),
        ),
        onPressed: onPressed,
        child: Row(
          children: [
            Icon(
              icon,
              color: Colors.grey.shade700,
            ),
            SizedBox(
              width: 10.0,
            ),
            Text(
              label,
              style: const TextStyle(color: Colors.black, fontSize: 16),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
