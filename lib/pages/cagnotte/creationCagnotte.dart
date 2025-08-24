import 'package:flutter/material.dart';

import 'creationCagnottePage1.dart';
import 'creationCagnottePage2.dart';
import 'creationCagnottePage3.dart';
import 'inviterParticipant1.dart';


class creationCagnotte extends StatefulWidget {
  const creationCagnotte({super.key});

  @override
  State<creationCagnotte> createState() => _creationCagnotteState();
}

class _creationCagnotteState extends State<creationCagnotte> {
  int _activeStepIndex = 0;

  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController pass = TextEditingController();
  TextEditingController address = TextEditingController();
  TextEditingController pincode = TextEditingController();

  List<Widget> stepContents() => [
    creationCagnottePage1(),
    creationCagnottePage2(),
    creationCagnottePage3(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          /// **Content at the Top**
          Expanded(
            flex: 8,
            child: stepContents()[_activeStepIndex],
            ),

          /// **Buttons at the Bottom**
          Container(
            width: MediaQuery.of(context).size.width*0.7,
            margin: const EdgeInsets.all(10),
            child:  Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: 130,
                  child: ElevatedButton(
                    onPressed: _activeStepIndex > 0
                        ? () {
                      setState(() {
                        _activeStepIndex -= 1;
                      });
                    }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade700,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 4),
                    ),
                    child: const Text("Précédent", style: TextStyle(color: Colors.white, fontSize: 16)),
                  ),
                ),

                SizedBox(
                  width: 130,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_activeStepIndex < stepContents().length - 1) {
                        setState(() {
                          _activeStepIndex += 1;
                        });
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) =>  inviterParticipant1()),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.shade700,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 4),
                    ),
                    child: _activeStepIndex==2? const Text("Lancer", style: TextStyle(color: Colors.white, fontSize: 16)):Text("Suivant", style: TextStyle(color: Colors.white, fontSize: 16)),
                  ),
                ),

              ],
            ),
          ),
          Spacer()
        ],
      ),
    );
  }

}
