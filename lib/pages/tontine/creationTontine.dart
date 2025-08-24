import 'package:flutter/material.dart';
import 'package:source_code/pages/tontine/creationTontinePage1.dart';
import 'package:source_code/pages/tontine/creationTontinePage2.dart';
import 'package:source_code/pages/tontine/creationTontinePage3.dart';

import 'ajouterParticipant1.dart';


class creationTontine extends StatefulWidget {
  const creationTontine({super.key});

  @override
  State<creationTontine> createState() => _creationTontineState();
}

class _creationTontineState extends State<creationTontine> {
  int _activeStepIndex = 0;

  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController pass = TextEditingController();
  TextEditingController address = TextEditingController();
  TextEditingController pincode = TextEditingController();

  List<Widget> stepContents() => [
    creationTontinePage1(),
    creationTontinePage2(),
    creationTontinePage3(),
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
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: stepContents()[_activeStepIndex],
            ),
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
                          MaterialPageRoute(builder: (context) =>  ajouterParticipant1()),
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
                    child: _activeStepIndex==2? const Text("Suivant", style: TextStyle(color: Colors.white, fontSize: 16)):Text("Suivant", style: TextStyle(color: Colors.white, fontSize: 16)),
                  ),
                ),

              ],
            ),
          ),

          Theme(
              data: ThemeData(
                colorScheme: const ColorScheme.light(
                  primary: Colors.green, // Change la couleur des steps actifs
                  secondary: Colors.green, // Change la couleur des steps terminés
                ),
              ),
              child: Expanded(
                flex: 1,
                child: Stepper(
                  elevation: 0,
                  type: StepperType.horizontal,
                  currentStep: _activeStepIndex,
                  steps: [
                    Step(
                      state: _activeStepIndex == 0
                          ? StepState.editing
                          : StepState.complete,
                      isActive: _activeStepIndex >= 0,
                      title: const Text('Etape 1'),
                      content: Container(),
                    ),
                    Step(
                      state: _activeStepIndex == 1
                          ? StepState.editing
                          : _activeStepIndex > 1
                          ? StepState.complete
                          : StepState.indexed,
                      isActive: _activeStepIndex >= 1,
                      title: const Text('Etape 2'),
                      content: Container(),
                    ),
                    Step(
                      state: _activeStepIndex == 2
                          ? StepState.editing
                          : StepState.indexed,
                      isActive: _activeStepIndex >= 2,
                      title: const Text('Etape 3'),
                      content: Container(),
                    ),
                  ],
                  controlsBuilder: (context, details) => const SizedBox(),
                ),)),
          const SizedBox(height: 40,),

        ],
      ),
    );
  }

}
