import 'package:flutter/material.dart';

class ajouterParticipant extends StatefulWidget {
  const ajouterParticipant({super.key});

  @override
  State<ajouterParticipant> createState() => _ajouterParticipantState();
}

class _ajouterParticipantState extends State<ajouterParticipant> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          "AJOUT DES PARTICIPANTS",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset("assets/image/codeqr.png"),
            const Padding(padding: EdgeInsets.all(12.0),
              child: Text("Ceci est le QR code de votre tontine que vous avez cree. Vous pouvez a present le partager aux utilisateur de E-FinBox que vous souhaitez compter parmi les participants de cette tontine.",textAlign: TextAlign.center,),),

            const SizedBox(height: 20.0,),
            SizedBox(
              width: 130,
              child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) =>  ajouterParticipant()),
                    );

                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade700,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 4),
                  ),
                  child: const Text("Partager", style: TextStyle(color: Colors.white, fontSize: 16)),

              ),
            ),
            const SizedBox(height: 30.0,),
            const Padding(padding: EdgeInsets.all(12.0),
              child: Text("Ou ajouter directement les membres grace a leur\n pseudo.",textAlign: TextAlign.center,),),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 130,
                  child: ElevatedButton(
                    onPressed: () {

                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade800,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 4),
                    ),
                    child: const Text("Pas maintenant", style: TextStyle(color: Colors.white, fontSize: 16)),
                  ),
                ),
              const SizedBox(width: 20.0,),
                SizedBox(
                  width: 130,
                  child: ElevatedButton(
                    onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) =>  ajouterParticipant()),
                        );

                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.shade700,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 4),
                    ),
                    child: const Text("Ajouter", style: TextStyle(color: Colors.white, fontSize: 16))
                  ),
                ),

              ],
            ),

          ],
        ),
      ),
    );
  }
}
