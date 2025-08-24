import 'package:flutter/material.dart';
import 'package:source_code/pages/parametre/AjouterHeritier.dart';
import 'package:source_code/pages/parametre/CreeCodePin.dart';

import 'ChangerNumero.dart';

class Confidentialite extends StatefulWidget {
  const Confidentialite({super.key});

  @override
  State<Confidentialite> createState() => _ConfidentialiteState();
}

class _ConfidentialiteState extends State<Confidentialite> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          "Confidentialité",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            SizedBox(
              height: 30.0,
            ),
            _buildButton(Icons.lock, "Modifiez votre code PIN de sécurité",
                Colors.grey.shade200, () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => Creecodepin()));
            }),
            _buildButton(Icons.call, "Modifier un numero", Colors.grey.shade200,
                () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => Changernumero()));
            }),
            _buildButton(Icons.baby_changing_station, "AJouter un Héritier",
                Colors.grey.shade200, () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => Ajouterheritier()));
            }),
          ],
        ),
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
