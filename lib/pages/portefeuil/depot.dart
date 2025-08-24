import 'package:flutter/material.dart';

class depot extends StatefulWidget {
  const depot({super.key});

  @override
  State<depot> createState() => _depotState();
}

class _depotState extends State<depot> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      body: Column(children: [
        const SizedBox(
          height: 30.0,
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
                    /*  Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) =,
                        );*/
                  },
                  icon: const CircleAvatar(
                    radius: 12,
                    backgroundColor: Colors.red,
                    child: Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 14,
                    ),
                  ))
            ],
          ),
        ),
        const SizedBox(
          height: 30,
        ),
        Container(
          color: const Color(0xFF1A904B),
          width: double.infinity,
          child: const Padding(
            padding: EdgeInsets.all(15.0),
            child: Text(
              "Vous êtes sur le point de créditer\n votre caisse liée à l’objectif d’epargner \npour sécuriser vos frais de scolarité.",textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
          ),
        ),
        const SizedBox(
          height: 20.0,
        ),
        Padding(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildTextField("Montant"),
              _buildTextField("Numéro de téléphone"),
              const SizedBox(
                height: 20.0,
              ),

              InkWell(
                onTap: () {
                  showReceptionDialog(context);
                },
                child: Container(
                  width: MediaQuery.of(context).size.width*0.3,
                  decoration: BoxDecoration(
                    color: Colors.green.shade700,
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.all(6.0),
                    child: Text("Valider",style: TextStyle(color: Colors.white), textAlign: TextAlign.center,),
                  ),
                ),
              )
            ],
          ),
        ),
      ]),
    );
  }

  Widget _buildTextField(String labelText) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            labelText,
            style: const TextStyle(fontSize: 14, color: Colors.black87),
          ),
          const SizedBox(height: 4),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(15.0),
            ),
            child: TextFormField(
              keyboardType: TextInputType.text,
              decoration: const InputDecoration(
                contentPadding: EdgeInsets.symmetric(
                  vertical: 12.0,
                  horizontal: 12.0,
                ),
                border: InputBorder.none,
              ),
            ),
          ),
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
                Image.asset("assets/image/headUp.png"),
              ],
            ),
          ),
        );
      },
    );
  }


}
