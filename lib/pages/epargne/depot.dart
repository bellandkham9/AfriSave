import 'package:flutter/material.dart';

import 'objectifAtteint.dart';

class depot extends StatefulWidget {
  const depot({super.key});

  @override
  State<depot> createState() => _depotState();
}

class _depotState extends State<depot> {

  bool depotReussi=false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.white,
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
                "PROCESSUS DE DEPOT DE FONDS",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(width: 10,),
              IconButton(
                  onPressed: () {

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
              "Vous êtes sur le point de créditer votre caisse liée à l’objectif d’epargner pour sécuriser vos frais de scolarité.",textAlign: TextAlign.center,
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
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ObjectifAtteint(),));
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
          content: depotReussi? Container(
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
                const Padding(padding: EdgeInsets.all(8.0),child: Text("Bravo Bertrand Michel ! caisse liée à l’objecti d’epargner pour sécuriser vos frais de scolarité a ét crédité de 25000 Fcfa. Encore un peu plus d’efforts et votre objectif sera atteint.",textAlign: TextAlign.center,),),
                SizedBox(height: 8.0,),
                const Padding(padding: EdgeInsets.all(8.0),child: Text("Plus que 10000 Fcfa pour tout boucler. Beaucoup de courage pour la suite.",textAlign: TextAlign.center,),),
                Spacer(),
                Image.asset("assets/image/headUp.png"),
              ],
            ),
          ):Container(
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset("assets/image/sad1.png"),
                    SizedBox(width: 10.0,),
                    Image.asset("assets/image/sad.png"),
                  ],
                ),

                const SizedBox(height: 10.0,),
                const Padding(padding: EdgeInsets.all(4.0),child: Text("Désolé!!! votre transaction n’a pas aboutit.",textAlign: TextAlign.center,),),
                Spacer(),
              ],
            ),
          ),
        );
      },
    );
  }


}
