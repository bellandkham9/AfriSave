import 'package:flutter/material.dart';

import '../cagnotte/cagnotte.dart';
import '../epargne/epargne.dart';
import '../portefeuil/portefeuil.dart';
import '../tontine/tontine.dart';

class acceuilPage extends StatefulWidget {
  const acceuilPage({super.key});

  @override
  State<acceuilPage> createState() => _acceuilPageState();
}

class _acceuilPageState extends State<acceuilPage> {

  bool _obscureText = true;
  String text="1258555";


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Hey, Salut !!!",
              style: TextStyle(fontWeight: FontWeight.bold ,color: Colors.black, fontSize: 14),
              overflow: TextOverflow.ellipsis, // Avoids overflow
            ),
            Text(
              "Michel KAYA",
              style: TextStyle(fontSize: 14),
              overflow: TextOverflow.ellipsis, // Avoids overflow
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(2.0),
            child: IconButton(
              onPressed: () {},
              icon: Image.asset("assets/image/notif.png"),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(2.0),
            child: IconButton(
              onPressed: () {},
              icon: Image.asset("assets/image/account.png"),
            ),
          ),
        ],
        leading: const Padding(
          padding: EdgeInsets.only(left: 8.0),
          child: Row(
            children: [
              CircleAvatar(
                backgroundImage: AssetImage("assets/image/profil.png"),
                radius: 20,
              ),
            ],
          ),
        ),
      ),

      body: Container(
        color: const Color(0xFFEBEBEB),
        child: Column(
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height*0.4,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Color(0xFF082D18), // Dark Green
                    Color(0xFF198E4B), // Light Green
                  ],
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 20.0,),
                  Container(
                    width: MediaQuery.of(context).size.width*0.95,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8.0)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20.0,right: 20,bottom: 8.0,top: 8.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                           Padding(padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                const Text("Espace total",textAlign: TextAlign.start,style: TextStyle(fontSize: 16,color: Colors.black,fontWeight: FontWeight.bold),),
                      Row(
                          children: [
                            Text(
                              _obscureText ? '*' * text.length : text, // Display asterisks or the actual text
                              style: const TextStyle(fontSize: 16), // Adjust style as needed
                            ),
                            IconButton(
                              icon: Icon(
                                _obscureText ? Icons.visibility_off : Icons.visibility,
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscureText = !_obscureText;
                                });
                              },
                            ),
                          ],
                        ),
                              ],
                            ),),
                          Image.asset("assets/image/secure.png"),

                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20.0,),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const PortefeuillePage(),));
                        },
                        child: Container(
                          width: MediaQuery.of(context).size.width*0.45,
                          decoration: BoxDecoration(
                            color: const Color(0xFF72AF8C),
                            borderRadius: BorderRadius.circular(8.0)
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset("assets/image/wallet.png"),
                                const Padding(padding: EdgeInsets.all(8.0),
                                child: Text("Mon \nportefeuille",textAlign: TextAlign.center,style: TextStyle(fontSize: 14,color: Colors.white,fontWeight: FontWeight.bold),),)
                              ],
                            ),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const epargne(),));
                        },
                        child: Container(
                          width: MediaQuery.of(context).size.width*0.45,
                          decoration: BoxDecoration(
                              color: const Color(0xFF72AF8C),
                              borderRadius: BorderRadius.circular(8.0)
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset("assets/image/securefolder.png"),
                                const Padding(padding: EdgeInsets.all(8.0),
                                  child: Text("Epargne\npersonelle",textAlign: TextAlign.center,style: TextStyle(fontSize: 14,color: Colors.white,fontWeight: FontWeight.bold),),)
                              ],
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 10.0,),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) =>  const cagnotte()));
                        },
                        child: Container(
                          width: MediaQuery.of(context).size.width*0.45,
                          decoration: BoxDecoration(
                              color: const Color(0xFF72AF8C),
                              borderRadius: BorderRadius.circular(8.0)
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset("assets/image/bagmoney.png"),
                                const Padding(padding: EdgeInsets.all(8.0),
                                  child: Text("Cagnote",textAlign: TextAlign.center,style: TextStyle(fontSize: 14,color: Colors.white,fontWeight: FontWeight.bold),),)
                              ],
                            ),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const tontine(),));
                        },
                        child: Container(
                          width: MediaQuery.of(context).size.width*0.45,
                          decoration: BoxDecoration(
                              color: const Color(0xFF72AF8C),
                              borderRadius: BorderRadius.circular(8.0)
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset("assets/image/collaborate.png"),
                                const Padding(padding: EdgeInsets.all(8.0),
                                  child: Text("Tontine",textAlign: TextAlign.center,style: TextStyle(fontSize: 14,color: Colors.white,fontWeight: FontWeight.bold),),)
                              ],
                            ),
                          ),
                        ),
                      )
                    ],
                  )
                ],
              ),
            )

          ],
        ),
      ),
  );
  }
}
