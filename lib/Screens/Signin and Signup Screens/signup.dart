import 'package:flutter/material.dart';
import 'package:pior/Auth/auth_services.dart';
import 'package:pior/Screens/Pages/BottomNavigationBar.dart';
import 'package:pior/Screens/Signin%20and%20Signup%20Screens/signin.dart';
import 'package:pior/Widgets/widgets.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _authService = AuthServices();

  void signUp() async {
    final email = _emailController.text;
    final password = _passwordController.text;

    try {
      await _authService.signUpWithEmailAndPassword(email, password);
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Bottomnavigationbar()),
      );
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Registration Successful')));
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 50),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image(
                  image: AssetImage('images/a14.png'),
                  width: 300,
                  height: 300,
                ),
                SizedBox(height: 10),
                Text(
                  'Sign Up',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20),
                ),
                SizedBox(height: 10),
                Text(
                  'Create An Account And \nChoose Your Favorite Menus',
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 80),
                SizedBox(
                  width: 350,
                  child: Textformfield(
                    controller: _nameController,
                    labelText: 'Name',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'This is Required';
                      } else {
                        return null;
                      }
                    },
                  ),
                ),
                SizedBox(height: 20),
                SizedBox(
                  width: 350,
                  child: Textformfield(
                    controller: _emailController,
                    labelText: 'E-mail',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'This is Required';
                      }
                      if (!value.contains('@')) {
                        return 'Please Enter A Valid Email';
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(height: 20),
                SizedBox(
                  width: 350,
                  child: Textformfield(
                    controller: _passwordController,
                    labelText: 'Password',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'This is Required';
                      }
                      if (value.length < 6) {
                        return 'Password Must Be Atleast 6 Characters';
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(height: 80),
                Reusabale_Button(
                  buttonText: 'Register',
                  onPressed: signUp,
                  backgroudcolor: Colors.green,
                  foregroundcolor: Colors.white,
                ),
                SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Have An Account?'),
                    SizedBox(width: 2),
                    TextButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => Signin(),));
                      },
                      child: Text(
                        'Sign In',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.green,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
