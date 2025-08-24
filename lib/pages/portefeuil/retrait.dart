import 'package:flutter/material.dart';
import 'package:source_code/pages/acceuil/felicitationPage.dart';
import 'package:source_code/pages/portefeuil/retraitPage1.dart';
import 'package:source_code/pages/portefeuil/retraitPage2.dart';
import 'package:source_code/pages/portefeuil/retraitPage3.dart';

class retrait extends StatefulWidget {
  const retrait({super.key});

  @override
  _retraitState createState() => _retraitState();
}

class _retraitState extends State<retrait> {
  int _activeStepIndex = 0;

  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController pass = TextEditingController();
  TextEditingController address = TextEditingController();
  TextEditingController pincode = TextEditingController();

  List<Widget> stepContents() => [
    retraitPage1(),
    retraitPage2(),
    RetraitPage3(),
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
        ],
      ),
    );
  }

}
