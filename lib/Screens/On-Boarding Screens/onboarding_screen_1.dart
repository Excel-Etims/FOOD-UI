import 'package:flutter/material.dart';
import 'package:pior/Screens/On-Boarding%20Screens/onboarding_screen_2.dart';
import 'package:pior/Screens/Signin%20and%20Signup%20Screens/signin.dart';
import 'package:pior/Widgets/widgets.dart';

class OnboardingScreen1 extends StatefulWidget {
  const OnboardingScreen1({super.key});

  @override
  State<OnboardingScreen1> createState() => _OnboardingScreen1State();
}

class _OnboardingScreen1State extends State<OnboardingScreen1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image(
                    image: AssetImage('images/LLOOO.png'),
                    width: 20,
                    height: 20,
                    color: Colors.green,
                  ),
                  SizedBox(width: 5),
                  Text(
                    'PIOR',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 50),
              Image(image: AssetImage('images/a12.png'), width: 500, height: 500),
              SizedBox(height: 10),
              Text(
                'All Your \nFavorites Foods',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
              ),
              SizedBox(height: 10),
              Text(
                'Order Your Favorite Menu With \nEasy On-Demand Delivery',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15),
              ),
              SizedBox(height: 20),
              Reusabale_Button(
                backgroudcolor: Colors.green,
                foregroundcolor: Colors.white,
                buttonText: 'Continue',
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => OnboardingScreen2()),
                  );
                },
              ),
              SizedBox(height: 10),
              Reusabale_Button(
                buttonText: 'Sign In',
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => Signin()),
                  );
                },
                backgroudcolor: Colors.white54,
                foregroundcolor: Colors.green,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
