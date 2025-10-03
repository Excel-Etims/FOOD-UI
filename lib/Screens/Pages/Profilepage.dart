import 'package:flutter/material.dart';
import 'package:pior/Screens/Pages/BottomNavigationBar.dart';

class Profilepage extends StatefulWidget {
  final Function(int) navigateToPage;
  const Profilepage({super.key, required this.navigateToPage});

  @override
  State<Profilepage> createState() => _ProfilepageState();
}

class _ProfilepageState extends State<Profilepage> {
  bool isNotificationsIconActive = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => Bottomnavigationbar(),));
          },
          icon: Icon(Icons.arrow_back_ios_rounded),
        ),
        title: Text(
          'Profile',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w900),
        ),
        actions: [
          IconButton(
            onPressed: () {
              isNotificationsIconActive = !isNotificationsIconActive;
            },
            icon: Icon(
              isNotificationsIconActive
                  ? Icons.notifications
                  : Icons.notifications_outlined,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              Container(
                height: 200,
                width: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(colors: [Colors.blue, Colors.black],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight)
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
