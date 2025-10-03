import 'package:flutter/material.dart';
import 'package:pior/Screens/Pages/BottomNavigationBar.dart';

class Cartpage extends StatefulWidget {
  final Function(int) navigateToPage;
  const Cartpage({super.key, required this.navigateToPage});

  @override
  State<Cartpage> createState() => _CartpageState();
}

class _CartpageState extends State<Cartpage> {
  bool isFavoritesIconActive = false;
  bool isNotificationsIconActive = false;
  int _quantity = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Bottomnavigationbar()),
            );
          },
          icon: Icon(Icons.arrow_back_ios_rounded),
        ),
        title: Text(
          'My Cart',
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
      body: Padding(
        padding: const EdgeInsets.all(35.0),
        child: SingleChildScrollView(
          child: Center(
            child: Column(
              children: [
                Image(image: AssetImage('assetName')),
                SizedBox(height: 20),
                Row(
                  children: [
                    Text('Beans'),
                    SizedBox(width: 50),
                    IconButton(
                      onPressed: () {
                        isFavoritesIconActive = !isFavoritesIconActive;
                      },
                      icon: Icon(
                        isFavoritesIconActive
                            ? Icons.favorite_outline
                            : Icons.favorite,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 5),
                Text('Nigerian Food'),
                SizedBox(height: 5),
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        if (_quantity > 1) {
                          setState(() {
                            _quantity--;
                          });
                        }
                      },
                      icon: Icon(Icons.remove_circle),
                    ),
                    SizedBox(width: 10),
                    Text('$_quantity'),
                    IconButton(
                      onPressed: () {
                        _quantity++;
                      },
                      icon: Icon(Icons.add_circle),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Text('Add Proteins?'),
                SizedBox(height: 5),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
