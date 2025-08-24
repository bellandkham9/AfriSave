import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:source_code/pages/acceuil/verificationCodePage.dart';

import 'confirmationPage.dart';
import 'connexionPage.dart';

class CreationCompte extends StatefulWidget {
  const CreationCompte({super.key});

  @override
  State<CreationCompte> createState() => _CreationCompteState();
}

class _CreationCompteState extends State<CreationCompte> {
  final _formKey = GlobalKey<FormState>();
  bool value = false;

  final TextEditingController controller = TextEditingController();
  bool _isChecked = false;
  bool _obscureText = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height,
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
                const Text(
                  "INSCRIPTION",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                      fontSize: 16),
                ),
                const Padding(
                    padding: EdgeInsets.only(top: 15, left: 10, right: 10),
                    child: SizedBox(
                      width: 230,
                      child: Text(
                        "Saisissez votre numéro de téléphone mobile et le mot de pass que vous aimeriez associer à la création de votre compte.",
                        textAlign: TextAlign.center,
                      ),
                    )),
                Container(
                  width: MediaQuery.of(context).size.width*0.8,
                  margin: const EdgeInsets.only(top: 35.0),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 15.0, right: 15.0),
                    child: Column(
                      children: [
                        _buildTextField("Votre nom", false),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Numéro de téléphone",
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
                            ],
                          ),
                        ),
                        _buildTextField("Mot de passe", true),
                        _buildTextField("Confirmation Mot de passe", true),
                      ],
                    ),
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(left: 10, right: 10),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Checkbox(
                                        activeColor: Colors.green.shade700,
                                        value: _isChecked,
                                        onChanged: (bool? newValue) {
                                          setState(() {
                                            _isChecked = newValue ?? false;
                                          });
                                        },
                                      ),
                                     const Column(
                                       children: [
                                         Text(
                                           "J’ai lu les conditions et j’accepte",
                                           textAlign: TextAlign.center,
                                         ),
                                         Text(
                                           "Cliquez pour lire les conditions d’utilisation",
                                           textAlign: TextAlign.center,
                                           style: TextStyle(
                                               color: Colors.green, fontSize: 12),
                                         ),
                                       ],
                                     )

                                    ],
                                  ),

                                ],
                              ),
                            ),
                          ],
                        )
                      ],
                    ),

                    Container(
                      width: MediaQuery.of(context).size.width * 0.5,
                      margin: const EdgeInsets.only(bottom: 8.0,top: 45.0),
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const confirmationPage()),
                          );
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
                          "S'inscrire",
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "J'ai dejà un compte",
                      style: TextStyle(color: Colors.black87),
                      textAlign: TextAlign.center,
                    ),
                    TextButton(
                        onPressed: () {
                         Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const connexionPage()),
                            );
                        },
                        child: const Text(
                          "Se Connecter",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, color: Colors.green),
                        )),
                  ],
                )
              ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String labelText, bool isPassword) {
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
              borderRadius: BorderRadius.circular(4.0),
            ),
            child: TextFormField(
              keyboardType: TextInputType.text,
              obscureText: isPassword ? _obscureText : false,
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 12.0,
                  horizontal: 12.0,
                ),
                border: InputBorder.none,
                prefixIcon: isPassword
                    ? const Icon(
                        Icons.lock,
                        color: Colors.grey,
                      )
                    : const SizedBox(),
                suffixIcon: isPassword
                    ? IconButton(
                        icon: Icon(
                          _obscureText
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: Colors.grey,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscureText = !_obscureText;
                          });
                        },
                      )
                    : const SizedBox(),
              ),
            ),
          ),
        ],
      ),
    );
  }


}
