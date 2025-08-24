import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

class Changernumero extends StatefulWidget {
  const Changernumero({super.key});

  @override
  State<Changernumero> createState() => _ChangernumeroState();
}

class _ChangernumeroState extends State<Changernumero> {
  final _formKey = GlobalKey<FormState>();
  bool value = false;

  final TextEditingController controller = TextEditingController();
  bool _isChecked = false;
  bool _obscureText = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text("Modifier un numéro"),
      ),
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height,
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: MediaQuery.of(context).size.width*0.95,
                height: 60,
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(4.0)),
                    gradient: LinearGradient(
                      colors: [Color(0xFF1A8F4C), Color(0xFF085328)],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    )),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.asset("assets/image/call.png"),
                      ),
                      const SizedBox(
                        width: 20.0,
                      ),
                      const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "Modifier  un numero ",
                            textAlign: TextAlign.center,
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
               Padding(
                  padding: const EdgeInsets.only(top: 15, left: 10, right: 10),
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width*0.8,
                    child: const Text(
                      "Indiquez votre ancien numéro de téléphone de ce compte  avec l'indicatif du pays:",
                      textAlign: TextAlign.center,style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  )),
              Container(
                width: MediaQuery.of(context).size.width*0.8,
                margin: const EdgeInsets.only(top: 35.0),
                child: Padding(
                  padding: const EdgeInsets.only(left: 15.0, right: 15.0),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Ancien Numéro de téléphone",
                              style:
                              TextStyle(fontSize: 14, color: Colors.black87),
                            ),
                            const SizedBox(height: 4),
                            Container(
                              child: IntlPhoneField(
                                flagsButtonPadding: const EdgeInsets.all(8),
                                dropdownIconPosition: IconPosition.trailing,
                                decoration: const InputDecoration(
                                  labelText: 'Phone Number',
                                  filled: true,
                                  fillColor: Colors.white,
                                ),
                                initialCountryCode: 'CM',
                                onChanged: (phone) {
                                  print(phone.completeNumber);
                                },
                              ),
                            ),
                            const SizedBox(height: 30.0,),
                            Padding(
                                padding: const EdgeInsets.only(top: 15,),
                                child: SizedBox(
                                  width: MediaQuery.of(context).size.width*0.8,
                                  child: const Text(
                                    "Indiquez votre nouveau numéro de téléphone de ce compte  avec l'indicatif du pays:",
                                    textAlign: TextAlign.center,style: TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                )),
                            const SizedBox(height: 20),
                            const Text(
                              "Ancien Numéro de téléphone",
                              style:
                              TextStyle(fontSize: 14, color: Colors.black87),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              child: IntlPhoneField(
                                flagsButtonPadding: const EdgeInsets.all(8),
                                dropdownIconPosition: IconPosition.trailing,
                                decoration: const InputDecoration(
                                  labelText: 'Phone Number',
                                  filled: true,
                                  fillColor: Colors.white,
                                ),
                                initialCountryCode: 'CM',
                                onChanged: (phone) {
                                  print(phone.completeNumber);
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30.0,),
              Container(
                width: MediaQuery.of(context).size.width * 0.5,
                margin: const EdgeInsets.only(bottom: 8.0,top: 45.0),
                child: ElevatedButton(
                  onPressed: () {
                    /*Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const confirmationPage()),
                        );*/
                  },
                  style: ButtonStyle(
                    backgroundColor:
                    WidgetStateProperty.all(Colors.green.shade700),
                    shape: WidgetStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                  ),
                  child: const Text(
                    "Changer de Numéro",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

}
