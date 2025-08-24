import 'package:flutter/material.dart';
import 'package:source_code/pages/portefeuil/retraitPage2.dart';
import 'package:source_code/pages/portefeuil/retraitPage3.dart';

class retraitPage2 extends StatefulWidget {
  const retraitPage2({super.key});

  @override
  State<retraitPage2> createState() => _retraitPage2State();
}

class _retraitPage2State extends State<retraitPage2> {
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
          SizedBox(
            height: 50.0,
          ),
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
                    onPressed: () {
                      /*Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const retraitPage2()),
                      );*/
                    },
                    icon: const CircleAvatar(
                      radius: 15,
                      backgroundColor: Colors.red,
                      child: Icon(
                        Icons.close,
                        color: Colors.white,
                      ),
                    ))
              ],
            ),
          ),
          const SizedBox(
            height: 30,
          ),
          Container(
            color: Colors.green.shade700,
            width: double.infinity,
            child: const Padding(
              padding: EdgeInsets.all(15.0),
              child: Text(
                "Vous êtes sur le point de retirer\nde l’argent de votre portefeuille",
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
            ),
          ),
          const SizedBox(
            height: 30.0,
          ),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.8,
            child: Column(
              children: [
                _buildTextField("Montant"),
                _buildTextField("Motif de retrait", isDropdown: true),
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    "L’argent retiré sera directement crédite sur \nle compte 6 50 00 74 13 qui est le numéro \nassocié à votre portefeuille E-FinBox.",
                    textAlign: TextAlign.center,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Checkbox(
                      activeColor: Colors.green.shade700,
                      value: _isChecked,
                      onChanged: (bool? newValue) {
                        setState(() {
                          _isChecked = newValue ?? false;
                        });
                      },
                    ),
                    const Column(
                      children: [
                        Text(
                          "J’accepte",
                          textAlign: TextAlign.center,
                        ),
                      ],
                    )
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 30.0,
          ),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.3,
            child: ElevatedButton(
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all(Colors.red.shade900),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const RetraitPage3()),
                );
              },
              child: const Text(
                "Retirer",
                style: TextStyle(color: Colors.white, fontSize: 16),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          Spacer(),
        ],
      ),
    );
  }

  Widget _buildTextField(String label,
      {String hintText = "",
      String initialValue = "",
      bool isDropdown = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style:
                  const TextStyle(fontSize: 14, fontWeight: FontWeight.normal)),
          const SizedBox(height: 5),
          isDropdown
              ? Container(
                  width: 500,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.green),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: "Hebdomadaire",
                      onChanged: (String? newValue) {},
                      items: ["Hebdomadaire", "Mensuel", "Annuel"]
                          .map(
                              (e) => DropdownMenuItem(value: e, child: Text(e)))
                          .toList(),
                    ),
                  ),
                )
              : TextFormField(
                  initialValue: initialValue,
                  decoration: InputDecoration(
                    hintText: hintText,
                    hintStyle: TextStyle(color: Colors.green.shade200),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Colors.green),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 12),
                  ),
                ),
        ],
      ),
    );
  }
}
