import 'package:flutter/material.dart';
import 'package:pior/Screens/Signin%20and%20Signup%20Screens/signup.dart';
import 'package:pior/Widgets/widgets.dart';

class OnboardingScreen2 extends StatefulWidget {
  const OnboardingScreen2({super.key});

  @override
  State<OnboardingScreen2> createState() => _OnboardingScreen2State();
}

class _OnboardingScreen2State extends State<OnboardingScreen2> {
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
              Image(image: AssetImage('images/a13.png'), width: 500, height: 500),
              SizedBox(height: 10),
              Text(
                'Get Delivery At \nYour Doorstep',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
              ),
              SizedBox(height: 10),
              Text(
                'Your Ready Order Should Be \nDelivered Quickly By Our Courier',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15),
              ),
              SizedBox(height: 20),
              Reusabale_Button(
                backgroudcolor: Colors.green,
                foregroundcolor: Colors.white,
                buttonText: 'Get Started',
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => Signup()),
                  );
                },
              ),
              SizedBox(height: 10),
              Reusabale_Button(
                buttonText: 'Sign Up',
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => Signup()),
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
