import 'package:flutter/material.dart';

import 'cagnotteTable.dart';

class inviterParticipant1 extends StatefulWidget {
  const inviterParticipant1({super.key});

  @override
  State<inviterParticipant1> createState() => _inviterParticipant1State();
}

class _inviterParticipant1State extends State<inviterParticipant1> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          "INVITER LES PARTICIPANTS",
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
              child: Text("Ceci est le QR code de votre cagnotte que vous avez créé. Vous pouvez à présent le partager aux utilisateurs de E-FinBox ou aux non utilisateurs de E-FinBox que vous souhaitez compter parmi les participants de cette vagnotte.",textAlign: TextAlign.center,),),

            const SizedBox(height: 20.0,),
            SizedBox(
              width: 130,
              child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const cagnotteTable(),));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade700,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 4),
                  ),
                  child: const Text("Partager le lien", style: TextStyle(color: Colors.white, fontSize: 16)),

              ),
            ),
            const SizedBox(height: 30.0,),

          ],
        ),
      ),
    );
  }
}
