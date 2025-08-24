import 'package:flutter/material.dart';
import 'package:source_code/pages/suivi/suivi.dart';

class suiviRecommandation extends StatefulWidget {
  const suiviRecommandation({super.key});

  @override
  State<suiviRecommandation> createState() => _suiviRecommandationState();
}

class _suiviRecommandationState extends State<suiviRecommandation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SUIVI ET RECOMMANDATIONS', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            buildButton(context, 'SUIVI', Colors.white, Color(0xFF085328), Color(0xFF1A8F4C), 70, Suivi()),
            buildButton(context, 'ASSISTANT VIRTUEL', Colors.white, Color(0xFF1A8F4C), Color(0xFF085328),70, AssistantVirtuelScreen()),
            buildButton(context, 'EDUCATION FINANCIERE',Colors.black, Colors.grey,Colors.grey, 70, EducationFinanciereScreen()),
            buildButton(context, 'Opportunités Financières Locale', Colors.black,Colors.grey.shade300, Colors.grey.shade300, 70,null),
            buildButton(context, 'Simulateur de budget', Colors.black, Colors.grey.shade300, Colors.grey.shade300, 70,null),
            buildButton(context, "Plan d’épargne guidé", Colors.black, Colors.grey.shade300, Colors.grey.shade300, 70, null),
            buildButton(context, "Jeux interactifs",Colors.black,  Colors.grey.shade300, Colors.grey.shade300, 70,null),
            buildButton(context, "COMMUNAUTE E-FinBox", Colors.white, Color(0xFF2E0C0C), Color(0xFF901E20), 70,null),
          ],
        ),
      ),
    );
  }

  Widget buildButton(BuildContext context, String text, Color color,Color color1, Color color2, double height, Widget? screen) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: InkWell(
        onTap: () {
          if (screen != null) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => screen),
            );
          }
        },
        child: Container(
          alignment: Alignment.center,
          width: double.infinity,
          height: height,
          decoration:  BoxDecoration(
              gradient: LinearGradient(
                colors: [color1, color2],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              )),
          child: Text(text, style:  TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16),textAlign: TextAlign.center,),
        ),
      ),
    );
  }
}

class SuiviScreen extends StatelessWidget {
  const SuiviScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SUIVI')),
      body: const Center(child: Text('Interface de Suivi')), // Remplace avec le vrai UI
    );
  }
}

class AssistantVirtuelScreen extends StatelessWidget {
  const AssistantVirtuelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ASSISTANT VIRTUEL')),
      body: Column(
        children: [
          Container(
              alignment: Alignment.center,
              width: double.infinity,
              height: MediaQuery.of(context).size.height*0.1,
              decoration:  const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF1A8F4C), Color(0xFF085328)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  )),
              child:const Text("Bienvenue dans l’espace ChatBox \nd’aide à l’éducation financière.",textAlign: TextAlign.center, style: TextStyle(color: Colors.white),)
          ),
          const Expanded(
            child: Center(child: Text('Chatbot en cours de développement...')),
          ),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Posez votre question",
                border: OutlineInputBorder(),
                suffixIcon: Icon(Icons.send, color: Colors.blue),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class EducationFinanciereScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('EDUCATION FINANCIERE')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              alignment: Alignment.center,
              width: double.infinity,
              height: MediaQuery.of(context).size.height*0.1,
              decoration:  const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF1A8F4C), Color(0xFF085328)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  )),
              child:Container(
                width:  MediaQuery.of(context).size.width*0.9,
                child: TextFormField(
                  style: const TextStyle(color: Colors.white), // White text color
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white, // Dark background for contrast
                    prefixIcon: const Icon(Icons.search, color: Colors.black), // White search icon
                    hintText: 'Search...',
                    hintStyle: const TextStyle(color: Colors.black), // Light gray placeholder
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30.0), // Rounded corners
                      borderSide: BorderSide.none, // No border
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 12.0), // Better vertical padding
                  ),
                ),
              )
            ),
            Container(
              width: double.infinity,
              child: Image.asset("assets/image/flutter.png",fit: BoxFit.fill,),
            )
          ],
        ),
      ),
    );
  }
}
