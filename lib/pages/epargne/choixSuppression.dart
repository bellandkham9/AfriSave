import 'package:flutter/material.dart';

class choixSuppression extends StatefulWidget {
  const choixSuppression({super.key});

  @override
  State<choixSuppression> createState() => _choixSuppressionState();
}

class _choixSuppressionState extends State<choixSuppression> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Spacer(),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              "Maintenant que votre objectif a été atteint et que\nvous aviez retirer vos fonds, vous pouvez soit\nsupprimer cette caisse ou la renouveller avec ce\nmeme objectif.",
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(
            height: 50.0,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildButton1("Supprimer", Colors.red.shade700),
              _buildButton2("Renouveller", Colors.green.shade700)
            ],
          ),
          Spacer(),
          Image.asset("assets/image/headUp.png"),
        ],
      ),
    );
  }

  /// Widget pour les boutons (Retrait, Dépôt, Transfert)
  Widget _buildButton1(String label, Color color,) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.35,
      child: ElevatedButton(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(color),
        ),
        onPressed: () {
          showReceptionDialog(context);
        },
        child: Text(
          label,
          style: const TextStyle(color: Colors.white, fontSize: 16),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildButton2(String label, Color color,) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.35,
      child: ElevatedButton(
        style: ButtonStyle(

          backgroundColor: WidgetStateProperty.all(color),
        ),
        onPressed: () {
         Navigator.pop(context);
        },
        child: Text(
          label,
          style: const TextStyle(color: Colors.white, fontSize: 16),
          textAlign: TextAlign.center,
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
                Image.asset("assets/image/check-mark 1.png"),
                const SizedBox(
                  height: 10.0,
                ),
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    "C’est fait! Cette caisse a été supprimée avec succes.A nous revoir au prochain objectif.",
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
