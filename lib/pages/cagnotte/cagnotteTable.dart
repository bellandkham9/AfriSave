import 'package:flutter/material.dart';
import 'package:source_code/pages/cagnotte/cagnotteTable1.dart';
import 'package:source_code/pages/cagnotte/cagnotteTable2.dart';
import 'package:source_code/pages/cagnotte/cagnotteTable3.dart';
import 'package:source_code/pages/cagnotte/cagnotteTable4.dart';
import 'package:source_code/pages/cagnotte/transfert3.dart';

class cagnotteTable extends StatefulWidget {
  const cagnotteTable({super.key});

  @override
  State<cagnotteTable> createState() => _cagnotteTableState();
}

class _cagnotteTableState extends State<cagnotteTable> {
  int _selectedIndex = 0;
  bool _obscureText = true;
  String text = "12585 FCFA";
  bool isToggled = false; // État du toggle
  bool voirPlus = false;
  bool participer = false;
  bool enCourt = false;
  bool termine = false;


  List<bool> isSelected = [false, false];

  void _toggleSelection(int index) {
    setState(() {
      for (int i = 0; i < isSelected.length; i++) {
        isSelected[i] = (i == index);
      }
    });
  }


  int _selectedIndex1 = 0;

  // List of pages
  final List<Widget> _pages = [
    cagnotteTable1(),
    CagnotteTable2(),
    CagnotteTable3(),
    CagnotteTable4()
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex1 = index;
    });
  }



  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    enCourt = true;
    termine = false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _selectedIndex1==0?AppBar(
        backgroundColor: Colors.white,
        actions: [
          Padding(
            padding: const EdgeInsets.all(2.0),
            child: IconButton(
              onPressed: () {},
              icon: Image.asset("assets/image/account.png"),
            ),
          ),
        ],
      ):AppBar(),
      body:_pages[_selectedIndex1], // Display selected page

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        currentIndex: _selectedIndex1,
        onTap: _onItemTapped,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        elevation: 10,
        items: [
          _buildBottomNavItem("Description", Colors.green, ""),
          _buildBottomNavItem("Information", Colors.green.shade900, ""),
          _buildBottomNavItem("Commentaire", Colors.red, "57"),
          _buildBottomNavItem("Participants", Colors.black, "128"),
        ],
      ),
    );
  }

  /// Widget pour les items de la Bottom Navigation Bar
  BottomNavigationBarItem _buildBottomNavItem(
      String label, Color color, String valeur) {
    return BottomNavigationBarItem(
      icon: CircleAvatar(
        radius: 15,
        backgroundColor: color,
        child: Text(
          valeur,
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white),
        ),
      ),
      activeIcon: CircleAvatar(
        radius: 18,
        backgroundColor: color,
        child: Text(
          valeur,
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white),
        ),
      ),
      label: label,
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
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.normal)),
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
