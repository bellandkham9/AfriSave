import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class RetraitPage3 extends StatefulWidget {
  const RetraitPage3({super.key});

  @override
  State<RetraitPage3> createState() => _RetraitPage3State();
}

class _RetraitPage3State extends State<RetraitPage3> {
  bool _isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 50.0),
          Padding(
            padding: const EdgeInsets.only(top: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "PROCESSUS DE RETRAIT DE FONDS",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const CircleAvatar(
                    radius: 15,
                    backgroundColor: Colors.red,
                    child: Icon(Icons.close, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          Container(
            color: Colors.green.shade700,
            width: double.infinity,
            padding: const EdgeInsets.all(15.0),
            child: const Text(
              "Vous êtes sur le point de retirer\nde l’argent de votre portefeuille",
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),
          const SizedBox(height: 30.0),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.8,
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    "Vérifiez vos messages et entrez le code\nsecret que nous vous avons envoyé sur le\nnuméro 6 50 00 74 13 pour finaliser votre\ntransaction.",
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 10.0),
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFE1E1E1),
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(color: Colors.green.shade100),
                  ),
                  width: MediaQuery.of(context).size.width * 0.7,
                  child: TextFormField(
                    decoration: InputDecoration(
                      hintStyle: TextStyle(color: Colors.green.shade200),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: const BorderSide(color: Colors.green),
                      ),
                      contentPadding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Vous n’avez pas reçu de code ?",
                        style: TextStyle(fontSize: 11),
                      ),
                      const SizedBox(width: 4.0),
                      InkWell(
                        onTap: () {
                          // Action pour renvoyer le code
                        },
                        child: const Text(
                          "Renvoyer un autre",
                          style: TextStyle(fontSize: 11, color: Colors.green),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30.0),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.3,
            child: ElevatedButton(
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all(Colors.green.shade700),
              ),
              onPressed: () {
                showReceptionDialog(context);
              },
              child: const Text(
                "Valider",
                style: TextStyle(color: Colors.white, fontSize: 16),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          const Spacer(),
        ],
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
            width: MediaQuery.of(context).size.width*0.8,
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
                          child: Icon(Icons.close,color: Colors.white,)),
                    ),
                  ],
                ),
                Spacer(),
                Image.asset("assets/image/aplause.png"),

                const SizedBox(height: 10.0,),
                const Padding(padding: EdgeInsets.all(8.0),child: Text("Félicitations! votre portefeuille E-FinBox a été crédité d’une somme de 20000 Fcfa par le 6 50 00 74 13.",textAlign: TextAlign.center,),),
                Spacer(),
              ],
            ),
          ),
        );
      },
    );
  }


}
