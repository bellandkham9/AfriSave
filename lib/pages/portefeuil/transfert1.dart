import 'package:flutter/material.dart';
import 'package:source_code/pages/portefeuil/transfert2.dart';

class transfert1 extends StatefulWidget {
  const transfert1({super.key});

  @override
  State<transfert1> createState() => _transfert1State();
}

class _transfert1State extends State<transfert1> {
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
          const SizedBox(
            height: 50.0,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "PROCESSUS DE TRANSFERT D’ARGENT",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              IconButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Ferme le popup
                },
                icon: const CircleAvatar(
                    backgroundColor: Colors.red,
                    radius: 12,
                    child: Icon(
                      Icons.close,
                      color: Colors.white,
                    )),
              ),
            ],
          ),
          const SizedBox(
            height: 45.0,
          ),
          Column(
            children: [
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  "Selectionnez le type de transfert \nque vous souhaitez effectuer.",
                  textAlign: TextAlign.center,
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 25.0),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.7,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => transfert2()),
                        );
                        _toggleSelection(0);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isSelected[0]
                            ? Colors.green.shade700
                            : Colors.white38,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 4),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Vers un autre compte E-FinBox",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: isSelected[0] ? Colors.white : Colors.black,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.7,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => transfert2()),
                        );
                        _toggleSelection(0);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isSelected[1]
                            ? Colors.green.shade700
                            : Colors.white38,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 4),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Vers un non utilisateur E-FinBox",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: isSelected[1] ? Colors.white : Colors.black,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
