import 'package:flutter/material.dart';


class Ajouterheritier extends StatefulWidget {
  const Ajouterheritier({super.key});

  @override
  State<Ajouterheritier> createState() => _AjouterheritierState();
}

class _AjouterheritierState extends State<Ajouterheritier> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Padding(
          padding: EdgeInsets.all(8.0),
          child: Text(
            "Joindre les Pieces",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
        backgroundColor: Colors.white,
      ),
      body: Column(
        children: [
          const SizedBox(
            height: 20,
          ),
          Container(
            width: MediaQuery.of(context).size.width * 0.98,
            height: 50,
            decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(8.0)),
                color: Color(0xFF19914B)),
            child:  Padding(
              padding: EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Image.asset("assets/image/heritier.png",width: 64,),
                  SizedBox(
                    width: 20.0,
                  ),
                  Text(
                    "Ajouter un Héritier",
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                const SizedBox(
                  height: 8.0,
                ),
                Padding(
                  padding: EdgeInsetsDirectional.all(8.0),
                  child: Text(
                    "Ajouter un héritier, une personne proche de votre choix qui pourra en cas d’indisponibilité ou incapacité effectuer des transactions en votre nom via votre compte E-FinBox. Cette personne héritera également des fonds de votre compte en cas de décès.",
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(
                  height: 10.0,
                ),
                Container(
                  width: MediaQuery.of(context).size.width*0.8,
                  child: Column(
                    children: [
                      _buildTextField("Nom complet de l'heritier"),
                      _buildTextField("Sexe",isDropdown: true),
                      _buildTextField("Pays de résidence",  isDropdown: true),

                    ],
                  ),
                ),
                const SizedBox(
                  height: 10.0,
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 50,
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(20.0)),
                      gradient: LinearGradient(
                        colors: [Color(0xFF1A8F4C),Color(0xFF085328)],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      )),
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      "Ajouter photo de l'heritier",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),

                const SizedBox(
                  height: 10.0,
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 50,
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(20.0)),
                      gradient: LinearGradient(
                        colors: [Color(0xFF085328), Color(0xFF1A8F4C)],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      )),
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      "Ajouter votre pièce d’identité de l'héritier",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),

                const SizedBox(
                  height: 90.0,
                ),
                Container(
                  alignment: Alignment.center,
                  width: MediaQuery.of(context).size.width*0.5,
                  height: 50,
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(8.0)),
                      color: Colors.green),
                  child: const Text(
                    "Enregistrer",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

/// Widget pour les boutons (Retrait, Dépôt, Transfert)

  Widget _buildTextField(String label, {String hintText = "", String initialValue = "", bool isDropdown = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.normal)),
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
                value: "M",
                onChanged: (String? newValue) {},
                items: ["M", "Chaque jour", "Annuel"]
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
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
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }



}
