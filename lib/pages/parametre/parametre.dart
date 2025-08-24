import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:source_code/pages/parametre/Confidentialite.dart';
import 'package:source_code/pages/parametre/Preference.dart';

import 'Avis.dart';
import 'Compte.dart';

class parametre extends StatefulWidget {
  const parametre({super.key});

  @override
  State<parametre> createState() => _parametreState();
}

class _parametreState extends State<parametre> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Padding(
          padding: EdgeInsets.all(8.0),
          child: Text(
            "PARAMETRES",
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
            width: MediaQuery.of(context).size.width,
            height: 80,
            decoration: const BoxDecoration(
                gradient: LinearGradient(
              colors: [Color(0xFF085328), Color(0xFF1A8F4C)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            )),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  CircleAvatar(
                    child: Image.asset("assets/image/profil.png"),
                  ),
                  const SizedBox(
                    width: 20.0,
                  ),
                  const Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "@MichelKAYA",
                        style: TextStyle(color: Colors.white),
                      ),
                      Text(
                        "+237 625 00 00",
                        style: TextStyle(color: Colors.white),
                      ),
                      Text(
                        "lemaildequlgmail.com",
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  )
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
                _buildButton(Icons.account_circle, "Mon compte",
                    Colors.grey.shade200, () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => Compte()));

                    }),
                const SizedBox(
                  height: 4.0,
                ),
                _buildButton(Icons.security, "Confidentialité",
                    Colors.grey.shade200, () {

                      Navigator.push(context, MaterialPageRoute(builder: (context) => Confidentialite()));
                    }),
                _buildButton(Icons.settings, "Préférences",
                    Colors.grey.shade200, () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => Preference()));

                      }),
                const SizedBox(
                  height: 4.0,
                ),
                _buildButton(Icons.info_outline, "A propos",
                    Colors.grey.shade200, () {}),
                const SizedBox(
                  height: 10.0,
                ),
                InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Avis(),));
                  },
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    height: 90,
                    decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(8.0)),
                        gradient: LinearGradient(
                          colors: [Color(0xFF085328), Color(0xFF1A8F4C)],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        )),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30.0),
                                  border:
                                      Border.all(color: Colors.green.shade400)),
                              child: CircleAvatar(
                                backgroundColor: Colors.white,
                                child: Image.asset("assets/image/good.png"),
                              ),
                            ),
                          ),
                          const SizedBox(
                            width: 30.0,
                          ),
                          const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                "Vos Avis comptent",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold),
                              ),
                              Text(
                                "Laisser un avis, une suggestion,\n proposition d'amélioration",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: Colors.white,
                                    fontStyle: FontStyle.italic),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 25.0,
                ),
                _buildButton(Icons.share, "Inviter les amis",
                    Colors.grey.shade200, () {}),
                SizedBox(
                  height: 4.0,
                ),
                _buildButton(Icons.add_reaction_sharp, "Encourager nous",
                    Colors.grey.shade200, () {}),
                const SizedBox(
                  height: 100.0,
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 50,
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(8.0)),
                      gradient: LinearGradient(
                        colors: [Color(0xFF2E0C0C), Color(0xFF901E20)],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      )),
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Icon(
                              Icons.logout,
                              color: Colors.black,
                            )),
                        SizedBox(
                          width: 30.0,
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "Se déconnecter",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 30.0,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Widget pour les boutons (Retrait, Dépôt, Transfert)
  Widget _buildButton(
      IconData icon, String label, Color color, VoidCallback onPressed) {
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(0.0)),
      width: MediaQuery.of(context).size.width * 0.95,
      child: ElevatedButton(
        style: ButtonStyle(
          elevation: const WidgetStatePropertyAll(0.0),
          backgroundColor: WidgetStateProperty.all(color),
        ),
        onPressed: onPressed,
        child: Row(
          children: [
            Icon(
              icon,
              color: Colors.grey.shade700,
            ),
            SizedBox(
              width: 10.0,
            ),
            Text(
              label,
              style: const TextStyle(color: Colors.black, fontSize: 16),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }


}
