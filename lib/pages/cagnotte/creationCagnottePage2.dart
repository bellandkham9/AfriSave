import 'package:flutter/material.dart';

class creationCagnottePage2 extends StatefulWidget {
  const creationCagnottePage2({super.key});

  @override
  State<creationCagnottePage2> createState() => _creationCagnottePage2State();
}

class _creationCagnottePage2State extends State<creationCagnottePage2> {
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
        actions: [
          InkWell(
            onTap: () {

            },
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                radius: 15,
                child: Image.asset("assets/image/account.png"),
              ),
            ),
          )
        ],
      ),
      body:Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            margin: const EdgeInsetsDirectional.only(top: 20.0),
            width: MediaQuery.of(context).size.width,
            padding: const EdgeInsetsDirectional.all(10.0),
            decoration: const BoxDecoration(
              color: Color(0xFF1A904B),
            ),
            child: Row(
              children: [
                Image.asset("assets/image/bagmoney.png"),
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    "CAGNOTTE",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Colors.white,fontWeight: FontWeight.normal),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Container(
            width: MediaQuery.of(context).size.width*0.8,
            child: Column(
              children: [
                const SizedBox(height: 30.0,),
                _buildTextField("Montant cible"),
                _buildTextField("Montant minimum à cotiser/ participant"),
                _buildTextField("Date limite de cotisation"),
              ],
            ),
          ),

        ],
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
                value: "Chaque mois",
                onChanged: (String? newValue) {},
                items: ["Chaque mois", "Chaque jour", "Annuel"]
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
