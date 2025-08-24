import 'package:flutter/material.dart';
import 'package:source_code/pages/portefeuil/transfert3.dart';

class transfert2 extends StatefulWidget {
  const transfert2({super.key});

  @override
  State<transfert2> createState() => _transfert2State();
}

class _transfert2State extends State<transfert2> {

  List<bool> isSelected = [false, false];

  void _toggleSelection(int index) {
    setState(() {
      for (int i = 0; i < isSelected.length; i++) {
        isSelected[i] = (i == index);
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 50.0,),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("PROCESSUS DE TRANSFERT D’ARGENT",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),),
              IconButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Ferme le popup
                },
                icon: const CircleAvatar(
                    backgroundColor: Colors.red,
                    radius: 12,
                    child: Icon(Icons.close,color: Colors.white,)),
              ),

            ],
          ),
          const SizedBox(height: 45.0,),
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(25.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _buildTextField("Destinateur/ numéro",isDropdown: true),
                    _buildTextField("Montant"),
                    _buildTextField("Motif"),
                    const SizedBox(
                      height: 20.0,
                    ),

                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => transfert3()),
                        );
                      },
                      child: Container(
                        width: MediaQuery.of(context).size.width*0.3,
                        decoration: BoxDecoration(
                          color: Colors.green.shade700,
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.all(6.0),
                          child: Text("Envoyer",style: TextStyle(color: Colors.white), textAlign: TextAlign.center,),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  Widget _buildTextField(String label, {bool isDropdown = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.normal)),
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
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
              ),
            ),
          )
              : TextFormField(
            decoration: InputDecoration(
              hintStyle: TextStyle(color: Colors.green.shade200),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: Colors.green),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }

}
