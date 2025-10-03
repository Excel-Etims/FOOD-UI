import 'package:flutter/material.dart';
import 'package:pior/Screens/Pages/BottomNavigationBar.dart';
import 'package:pior/Widgets/widgets.dart';

class Menupage extends StatefulWidget {
  final Function(int) navigateToPage;
  const Menupage({super.key, required this.navigateToPage});

  @override
  State<Menupage> createState() => _MenupageState();
}

class _MenupageState extends State<Menupage> {
  bool isNotificationsIconActive = false;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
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
            'Menu',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w900),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              onPressed: () {
                setState(() {
                  isNotificationsIconActive = !isNotificationsIconActive;
                });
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
          padding: const EdgeInsets.symmetric(horizontal: 35),
          child: Column(
            children: [
              Text('Our Foods', style: TextStyle(fontSize: 11)),
              SizedBox(height: 3),
              Text(
                'Special For You',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.green,
                  fontWeight: FontWeight.w900,
                ),
              ),
        
              SizedBox(height: 15),
              SizedBox(
                width: 350,
                child: TextFormField(
                  decoration: InputDecoration(
                    fillColor: Colors.grey[300],
                    label: Row(
                      children: [
                        Icon(Icons.search_outlined),
                        SizedBox(width: 2),
                        Text('Search Your Menus'),
                      ],
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              TabBar(
                indicatorColor: Colors.green,
                labelColor: Colors.green,
                unselectedLabelColor: Colors.grey,
                tabs: [
                  Tab(text: 'All'),
                  Tab(text: 'Top of The Week'),
                  Tab(text: 'Categories'),
                ],
              ),
              SizedBox(height: 20),
              Expanded(
                child: TabBarView(
                  children: [
                    SingleChildScrollView(
                      child: Column(
                        children: [
                          Row(
                            children: [
                              FoodContainer(
                                width: 150,
                                assetName: 'images/a16.png',
                                foodName: 'Beans and Rice',
                                amount: 'NGN 2,000',
                              ),
                              SizedBox(width: 25),
                              FoodContainer(
                                width: 150,
                                assetName: 'images/a17.jpg',
                                foodName: 'Beans',
                                amount: 'NGN 1,000',
                              ),
                            ],
                          ),
                          SizedBox(height: 20),
                          Row(
                            children: [
                              FoodContainer(
                                width: 150,
                                assetName: 'images/a18.jpg',
                                foodName: 'Beans and Rice',
                                amount: 'NGN 1,500',
                              ),
                              SizedBox(width: 25),
                              FoodContainer(
                                width: 150,
                                assetName: 'images/a19.jpg',
                                foodName: 'Plantain',
                                amount: 'NGN 1,000',
                              ),
                            ],
                          ),
                          SizedBox(height: 20),
                          Row(
                            children: [
                              FoodContainer(
                                width: 150,
                                assetName: 'images/a20.jpg',
                                foodName: 'Yam and Stew',
                                amount: 'NGN 1,500',
                              ),
                              SizedBox(width: 25),
                              FoodContainer(
                                width: 150,
                                assetName: 'images/a12.png',
                                foodName: 'Indomie',
                                amount: 'NGN 1,800',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
        
                    SingleChildScrollView(
                      child: Column(
                        children: [
                          Row(
                            children: [
                              FoodContainer(
                                width: 150,
                                assetName: 'images/a16.png',
                                foodName: 'Beans and Rice',
                                amount: 'NGN 2,000',
                              ),
                              SizedBox(width: 25),
                              FoodContainer(
                                width: 150,
                                assetName: 'images/a17.jpg',
                                foodName: 'Beans',
                                amount: 'NGN 1,000',
                              ),
                            ],
                          ),
                          SizedBox(height: 20),
                          Row(
                            children: [
                              FoodContainer(
                                width: 150,
                                assetName: 'images/a18.jpg',
                                foodName: 'Beans and Rice',
                                amount: 'NGN 1,500',
                              ),
                              SizedBox(width: 25),
                              FoodContainer(
                                width: 150,
                                assetName: 'images/a19.jpg',
                                foodName: 'Plantain',
                                amount: 'NGN 1,000',
                              ),
                            ],
                          ),
                          SizedBox(height: 20),
                          Row(
                            children: [
                              FoodContainer(
                                width: 150,
                                assetName: 'images/a20.jpg',
                                foodName: 'Yam and Stew',
                                amount: 'NGN 1,500',
                              ),
                              SizedBox(width: 25),
                              FoodContainer(
                                width: 150,
                                assetName: 'images/a12.png',
                                foodName: 'Indomie',
                                amount: 'NGN 1,800',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
        
                    SingleChildScrollView(
                      child: Column(
                        children: [
                          Row(
                            children: [
                              FoodContainer(
                                width: 150,
                                assetName: 'images/a16.png',
                                foodName: 'Beans and Rice',
                                amount: 'NGN 2,000',
                              ),
                              SizedBox(width: 25),
                              FoodContainer(
                                width: 150,
                                assetName: 'images/a17.jpg',
                                foodName: 'Beans',
                                amount: 'NGN 1,000',
                              ),
                            ],
                          ),
                          SizedBox(height: 20),
                          Row(
                            children: [
                              FoodContainer(
                                width: 150,
                                assetName: 'images/a18.jpg',
                                foodName: 'Beans and Rice',
                                amount: 'NGN 1,500',
                              ),
                              SizedBox(width: 25),
                              FoodContainer(
                                width: 150,
                                assetName: 'images/a19.jpg',
                                foodName: 'Plantain',
                                amount: 'NGN 1,000',
                              ),
                            ],
                          ),
                          SizedBox(height: 20),
                          Row(
                            children: [
                              FoodContainer(
                                width: 150,
                                assetName: 'images/a20.jpg',
                                foodName: 'Yam and Stew',
                                amount: 'NGN 1,500',
                              ),
                              SizedBox(width: 25),
                              FoodContainer(
                                width: 150,
                                assetName: 'images/a12.png',
                                foodName: 'Indomie',
                                amount: 'NGN 1,800',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
        
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
