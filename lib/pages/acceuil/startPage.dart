import 'package:flutter/material.dart';

import 'crationComptePage.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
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
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: _onPageChanged,
              children: [
                _buildPage1("Page 1", Colors.blue),
                _buildPage2("Page 2", Colors.white),
                _buildPage3("Page 3", Colors.white),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPage1(String text, Color color) {
    return Container(
      color: color,
      child: Stack(
        fit: StackFit.expand, // Ensures the background covers the entire screen
        children: [
          // Background Image
          Image.asset(
            "assets/image/lancement.jpg", // Change this to your image path
            fit: BoxFit.cover, // Ensures the image covers the screen
          ),
          SizedBox(height: MediaQuery.of(context).size.height * 0.8),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (index) => _buildIndicator(index)),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildPage2(String text, Color color) {
    return Container(
      color: color,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Image.asset("assets/image/phones.png"),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(top: 15.0),
              width: MediaQuery.of(context).size.width * 0.7,
              child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Align(
                  child: Text(
                    "Epargnez votre argent à votre rythme grâce à notre solution mobile et changez enfin votre perception de l’épargne en un exercice de discipline et de progression vers des objectifs concrets.",
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.2,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) => _buildIndicator(index)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage3(String text, Color color) {
    return Container(
      color: color,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Image.asset("assets/image/userphone.png"),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(top: 15.0),
              width: MediaQuery.of(context).size.width * 0.7,
              child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Align(
                  child: Text(
                    "ixez vous des objectifs financiers et atteignez les grâce à notre application.",
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.30,
            ),
            Container(
              width: MediaQuery.of(context).size.width * 0.7,
              margin: const EdgeInsets.only(bottom: 8.0),
              child: ElevatedButton(
                onPressed: () {},
                style: ButtonStyle(
                  backgroundColor:
                      WidgetStateProperty.all(Colors.grey.shade100),
                  shape: WidgetStateProperty.all(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                ),
                child: const Text(
                  "Se connecter",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black87, fontSize: 16),
                ),
              ),
            ),
            Container(
              width: MediaQuery.of(context).size.width * 0.7,
              margin: const EdgeInsets.only(bottom: 8.0),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const CreationCompte()),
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
                  "Créer un compte",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.02,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) => _buildIndicator(index)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIndicator(int index) {
    return InkWell(
      onTap: () => _pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        width: _currentPage == index ? 15 : 10,
        height: _currentPage == index ? 15 : 10,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: _currentPage == index ? Colors.green.shade700 : Colors.grey,
        ),
      ),
    );
  }
}
