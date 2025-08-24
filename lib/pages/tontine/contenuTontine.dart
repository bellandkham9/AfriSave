
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class ContenuTontine extends StatefulWidget {
  const ContenuTontine({super.key});

  @override
  State<ContenuTontine> createState() => _ContenuTontineState();
}

class _ContenuTontineState extends State<ContenuTontine> {
  int _selectedIndex = 0;
  bool _obscureText = true;
  String text = "1258555";
  bool voirPlus = false;
  bool isAdmin = true;
  bool evolu = true;
  bool histo = false;
  bool cotis = true;
  bool part1 = false;
  bool clicked = true;
  List<bool> isSelected = [true, false, false, false];

  void _toggleSelection(int index) {
    setState(() {
      isSelected = List.generate(isSelected.length, (i) => i == index);

      if (isSelected.indexOf(true) == 0) {
        evolu=true;
      }
      if (isSelected.indexOf(true) == 1) {
        evolu=false;
      }
      if (isSelected.indexOf(true) == 2) {
        cotis=true;
      }
      if (isSelected.indexOf(true) == 3) {
        cotis=false;
      }




      part1 = isSelected.indexOf(true) < 2;
    });
  }

  int? selectedNumber1;
  int? selectedNumber2;
  int? selectedNumber3;
  final List<int> numbers = List.generate(10, (index) => index + 1);

  List<bool> clickedList = List.generate(4, (index) => false);
  List<bool> isAdminList = [true, false, true, false]; // Simule les rôles admin

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          "ONG les femmes battantes",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              backgroundColor: Colors.white,
              radius: 21,
              child: IconButton(
                onPressed: () {},
                icon: Image.asset("assets/image/account.png"),
              ),
            ),
          ),
        ],
      ),
      body: Container(
        color: const Color(0xFFEBEBEB),
        child: Column(
          children: [
            // Solde disponible
            Container(
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.18,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Color(0xFF082D18), Color(0xFF198E4B)],
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 20.0),
                  Container(
                    width: MediaQuery.of(context).size.width * 0.95,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE2EEE8),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Montant actuel",
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Row(
                                children: [
                                  Text(
                                    _obscureText ? '*' * text.length : text,
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                  IconButton(
                                    icon: Icon(_obscureText
                                        ? Icons.visibility_off
                                        : Icons.visibility),
                                    onPressed: () {
                                      setState(() {
                                        _obscureText = !_obscureText;
                                      });
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Image.asset("assets/image/collaborate.png"),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10.0),

            // Boutons Evolution / Historique
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ToggleButtons(
                    borderRadius: BorderRadius.circular(30.0),
                    isSelected: isSelected,
                    selectedColor: Colors.white,
                    fillColor: Colors.green.shade700,
                    color: Colors.black,
                    onPressed: _toggleSelection,
                    children: const [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.0),
                        child: Text("Evolution"),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.0),
                        child: Text("Historique"),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.0),
                        child: Text("Cotiser"),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.0),
                        child: Text("Retirer"),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            part1
                ? Expanded(
                    child: voirPlus
                        ? evolu
                            ? Column(
                                children: [
                                  Container(
                                    width:
                                        MediaQuery.of(context).size.width * 0.9,
                                    height: 200,
                                    color: Colors.grey.shade300,
                                  ),
                                  SizedBox(
                                    height: 8.0,
                                  ),
                                  Expanded(
                                    child: ListView.builder(
                                      itemCount: 4,
                                      itemBuilder: (context, index) {
                                        return Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Container(
                                            width: 500,
                                            height: 65,
                                            decoration: BoxDecoration(
                                              color: Colors.grey.shade400,
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.all(4.0),
                                                child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Row(
                                                        children: [
                                                          CircleAvatar(
                                                            radius: 30,
                                                            child: Image.asset(
                                                                "assets/image/profil.png"),
                                                          ),
                                                          const SizedBox(
                                                              width: 8),
                                                          const Text(
                                                            "Michel K",
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .black),
                                                          ),
                                                        ],
                                                      ),
                                                      Row(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .center,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .end,
                                                        children: [
                                                          isAdmin
                                                              ? const Text(
                                                                  "Admin",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .red))
                                                              : const SizedBox(
                                                                  width: 10.0,
                                                                ),
                                                          const SizedBox(
                                                            width: 4.0,
                                                          ),
                                                          Container(
                                                            width: 50,
                                                            height: 50,
                                                            decoration:
                                                                BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          30),
                                                              border: Border.all(
                                                                  color: Colors
                                                                      .green),
                                                            ),
                                                            child:
                                                                const CircleAvatar(
                                                              radius: 30,
                                                              backgroundColor:
                                                                  Colors.white,
                                                              child: Text(
                                                                '0%',
                                                                textAlign:
                                                                    TextAlign
                                                                        .center,
                                                              ),
                                                            ),
                                                          )
                                                        ],
                                                      ),
                                                    ]),
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              )
                            : Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: ListView.builder(
                                  itemCount: 8,
                                  itemBuilder: (context, index) {
                                    return Card(
                                      color: Colors.white,
                                      margin: const EdgeInsets.symmetric(
                                          vertical: 8),
                                      child: ListTile(
                                        title: const Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Francine KWPANG a effectuée un",
                                              style: TextStyle(fontSize: 10),
                                            ),
                                            Row(
                                              children: [
                                                Text(
                                                  "versement de",
                                                  style: TextStyle(
                                                      fontSize: 10,
                                                      color: Colors.black),
                                                ),
                                                SizedBox(
                                                  width: 8.0,
                                                ),
                                                Text(
                                                  "+5000 FCFA",
                                                  style: TextStyle(
                                                      fontSize: 10,
                                                      color: Colors.green),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        leading: Image.asset(
                                            "assets/image/sendmail.png"),
                                        trailing: const Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              '1-10-2024',
                                              style: TextStyle(
                                                  color: Colors.green,
                                                  fontSize: 10),
                                            ),
                                            Text(
                                              "11:52 am",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: 10),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              )
                        : const SizedBox.shrink(),
                  )
                : Expanded(
                    child: voirPlus
                        ? cotis
                            ? Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      _buildTextField(
                                          "Numéro/Mon portefeuille E-FinBox",
                                          isDropdown: true),
                                      _buildTextField("Montant"),
                                      const SizedBox(
                                        height: 20.0,
                                      ),
                                      InkWell(
                                        onTap: () {
                                          showReceptionDialog(context);
                                        },
                                        child: Container(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.3,
                                          decoration: BoxDecoration(
                                            color: Colors.green.shade700,
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          child: const Padding(
                                            padding: EdgeInsets.all(6.0),
                                            child: Text(
                                              "Valider",
                                              style: TextStyle(
                                                  color: Colors.white),
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              )
                            : Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  children: [
                                    const SizedBox(height: 20.0),
                                    Container(
                                      width: MediaQuery.of(context).size.width *
                                          0.95,
                                      color: Colors.red.shade900,
                                      padding: const EdgeInsets.all(4.0),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Padding(
                                            padding: EdgeInsets.all(4.0),
                                            child: Text(
                                              "Historique des retraits",
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  color: Colors.white),
                                            ),
                                          ),
                                          Container(
                                            width: 100,
                                            height: 30,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(15.0),
                                              color: Colors.black,
                                            ),
                                            alignment: Alignment.center,
                                            child: const Text(
                                              "Voir tout",
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 8.0),
                                    Container(
                                      width: MediaQuery.of(context).size.width *
                                          0.9,
                                      padding: const EdgeInsets.all(8.0),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        image: const DecorationImage(
                                          image: AssetImage(
                                              "assets/image/headUp.png"), // Remplace par ton image
                                          fit: BoxFit
                                              .cover, // Ajuste l'image pour couvrir tout le container
                                        ),
                                      ),
                                      child: Container(
                                        padding: const EdgeInsets.all(8.0),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          color: Colors.grey.shade200.withOpacity(
                                              0.8), // Ajoute une opacité pour mieux lire le texte
                                        ),
                                        child: const Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              "Félicitations à vous tous!!!! Nous sommes le 25 Mars et vous avez atteint votre objectif du groupe de ce moi de mars et c’est le tours de Francine KPWANG de bénéficifier des fonds de cette cotisation d’apres l’ordre que vous avez Prédéfenit lors de la création de cette tontine.",
                                              textAlign: TextAlign.center,
                                            ),
                                            SizedBox(height: 8.0),
                                            Text(
                                              "Veuillez donc à chacun valider en cochant la case devant vos noms afin que cette somme soit verser automatiquement dans le portefeuille E-FinBox de Francine KPWANG.",
                                              textAlign: TextAlign.center,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 8.0),
                                    voirPlus
                                        ? Expanded(
                                            child: ListView.builder(
                                              itemCount: 4,
                                              itemBuilder: (context, index) {
                                                return Padding(
                                                  padding: const EdgeInsets
                                                      .symmetric(vertical: 4.0),
                                                  child: GestureDetector(
                                                    onTap: () {
                                                      setState(() {
                                                        clickedList[index] =
                                                            !clickedList[index];
                                                      });
                                                    },
                                                    child: Container(
                                                      height: 65,
                                                      decoration: BoxDecoration(
                                                        color:
                                                            clickedList[index]
                                                                ? Colors.green
                                                                    .shade700
                                                                : Colors.grey
                                                                    .shade400,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 8.0),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Row(
                                                            children: [
                                                              CircleAvatar(
                                                                radius: 30,
                                                                child: Image.asset(
                                                                    "assets/image/profil.png"),
                                                              ),
                                                              const SizedBox(
                                                                  width: 8),
                                                              const Text(
                                                                "Michel K",
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .black),
                                                              ),
                                                            ],
                                                          ),
                                                          Row(
                                                            children: [
                                                              if (isAdminList[
                                                                  index])
                                                                const Text(
                                                                  "Admin",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .red,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold),
                                                                ),
                                                              const SizedBox(
                                                                  width: 4.0),
                                                              Container(
                                                                width: 50,
                                                                height: 50,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              30),
                                                                  border: Border.all(
                                                                      color: Colors
                                                                          .green),
                                                                ),
                                                                child:
                                                                    CircleAvatar(
                                                                  radius: 30,
                                                                  backgroundColor:
                                                                      Colors
                                                                          .white,
                                                                  child: Image
                                                                      .asset(
                                                                          "assets/image/greenchek.png"),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              },
                                            ),
                                          )
                                        : const SizedBox.shrink(),
                                  ],
                                ),
                              )
                        : const SizedBox(),
                  ),

            // Bouton Voir tout
            TextButton(
              onPressed: () {
                setState(() {
                  voirPlus = !voirPlus;
                });
              },
              child: Text(
                voirPlus ? "Voir moins" : "Voir tout",
                style: TextStyle(color: Colors.green.shade900),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, {bool isDropdown = false}) {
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
                  decoration: InputDecoration(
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

  void showReceptionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          content: Container(
            color: Colors.white,
            width: MediaQuery.of(context).size.width * 0.8,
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
                          child: Icon(
                            Icons.close,
                            color: Colors.white,
                          )),
                    ),
                  ],
                ),
                Spacer(),
                Image.asset("assets/image/aplause.png"),
                const SizedBox(
                  height: 10.0,
                ),
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    "Bravo Michel KAYA! Vous avez cotisé 5000 Fcfa. Encore un peu plus d’effort et tu atteindra ta cible individuel qui est de 20000Fcfa.",
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(
                  height: 10.0,
                ),
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    "Reste=15000Fcfa",
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(
                  height: 10.0,
                ),
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    "Beaucoup de courage pour la suite!!!!",
                    textAlign: TextAlign.center,
                  ),
                ),
                const Spacer(),
                Image.asset("assets/image/headUp.png"),
              ],
            ),
          ),
        );
      },
    );
  }
}
