import 'package:flutter/material.dart';

class creationTontinePage2 extends StatefulWidget {
  const creationTontinePage2({super.key});

  @override
  State<creationTontinePage2> createState() => _creationTontinePage2State();
}

class _creationTontinePage2State extends State<creationTontinePage2> {
  List<bool> isSelected = [false, false];

  void _toggleSelection(int index) {
    setState(() {
      for (int i = 0; i < isSelected.length; i++) {
        isSelected[i] = (i == index);
      }
    });
  }

  PageController _pageController = PageController();
  int _currentPage = 0;
  void _onPageChanged(int index) {
    setState(() {
      _currentPage = index;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Image.asset("assets/image/parametre.png"),
        title: const Text(
          "CREATION D'UNE TONTINE",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        actions: [
          InkWell(
            onTap: () {

            },
            child: CircleAvatar(
              radius: 15,
              backgroundColor: Colors.red.shade700,
              child: const Icon(Icons.close,color: Colors.white,),
            ),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              "Chaque tontine est égale à un objectif\nfinancier de groupe à atteindre.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Color(0xFF1A904B),
                borderRadius: BorderRadius.circular(5),
              ),
              child: const Text(
                "Définissez vous un objectif de groupe smart aujourd’hui et épargnez à votre rythme pour l’atteindre.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: Colors.white,fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: MediaQuery.of(context).size.width*0.8,
              child: Column(
                children: [
                  _buildTextField("Montant cible du groupe"),
                  _buildTextField("Montant individuel par participant"),
                  _buildTextField("Echeancier(Date de deblocage)",  isDropdown: true),

                ],
              ),
            ),
            const SizedBox(height: 20),

          ],
        ),
      ),
    );
  }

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
                value: "Chaque 25 du mois",
                onChanged: (String? newValue) {},
                items: ["Chaque 25 du mois", "Chaque jour", "Annuel"]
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
