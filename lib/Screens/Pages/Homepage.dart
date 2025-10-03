import 'package:flutter/material.dart';
import 'package:pior/Widgets/widgets.dart';

class Homepage extends StatefulWidget {
  final Function(int) navigateToPage;
  const Homepage({super.key, required this.navigateToPage});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  bool isNotificationsIconActive = false;
  bool isSettingsIconActive = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Home',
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
          SizedBox(width: 2),
          IconButton(
            onPressed: () {
              setState(() {
                isSettingsIconActive = !isSettingsIconActive;
              });
            },
            icon: Icon(
              isSettingsIconActive ? Icons.settings : Icons.settings_outlined,
            ),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.green),
              child: Row(
                children: [
                  Image(
                    image: AssetImage('images/LLOOO.png'),
                    width: 20,
                    height: 20,
                  ),
                  SizedBox(width: 3),
                  Text('PIRO', style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
            ListTile(
              leading: Icon(Icons.home_outlined),
              title: Text('Home'),
              onTap: () {
                Navigator.pop(context);
                widget.navigateToPage(0);
              },
            ),
            SizedBox(height: 10),
            ListTile(
              leading: Icon(Icons.menu_outlined),
              title: Text('Menu'),
              onTap: () {
                Navigator.pop(context);
                widget.navigateToPage(1);
              },
            ),
            SizedBox(height: 10),
            ListTile(
              leading: Icon(Icons.shopping_bag_outlined),
              title: Text('Cart'),
              onTap: () {
                Navigator.pop(context);
                widget.navigateToPage(2);
              },
            ),
            SizedBox(height: 10),
            ListTile(
              leading: Icon(Icons.person_outline),
              title: Text('Profile'),
              onTap: () {
                Navigator.pop(context);
                widget.navigateToPage(3);
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 35),
                child: Column(
                  children: [
                    SizedBox(
                      width: 350,
                      child: TextFormField(
                        decoration: InputDecoration(
                          fillColor: Colors.grey[300],
                          label: Row(
                            children: [
                              Icon(Icons.search_outlined),
                              SizedBox(width: 2),
                              Text('Search With PIRO'),
                            ],
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Container(
                      width: 350,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20.0),
                        color: Colors.green,
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(15.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  'Delivery To Home',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                  ),
                                ),
                                SizedBox(width: 100),
                                IconButton(
                                  onPressed: () {},
                                  icon: Icon(
                                    Icons.arrow_forward_ios_outlined,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              '121 Aka Road, Uyo, Akwa Ibom State',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                              ),
                            ),
                            SizedBox(height: 10),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                fixedSize: Size(100, 5),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                backgroundColor: Colors.white70,
                                foregroundColor: Colors.green,
                              ),
                              onPressed: () {},
                              child: Text('24 Hrs'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Container(
                      width: 350,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20.0),
                        color: Colors.grey[300],
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(10.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Bread and Beans',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 15,
                                  ),
                                ),
                                Text(
                                  'Discount 15%',
                                  style: TextStyle(
                                    color: Colors.green,
                                    fontSize: 11,
                                  ),
                                ),
                                SizedBox(height: 10),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    fixedSize: Size(150, 5),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    backgroundColor: Colors.green,
                                    foregroundColor: Colors.white,
                                  ),
                                  onPressed: () {},
                                  child: Text('Order Now'),
                                ),
                              ],
                            ),

                            Image(
                              image: AssetImage('images/a15.png'),
                              width: 100,
                              height: 100,
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          'Top Of The Week',
                          style: TextStyle(fontWeight: FontWeight.w900),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    SizedBox(
                      height: 250,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            FoodContainer(
                              width: 200,
                              assetName: 'images/a16.png',
                              foodName: 'Beans and Rice',
                              amount: 'NGN 2,000',
                            ),
                            SizedBox(width: 25),
                            FoodContainer(
                              width: 200,
                              assetName: 'images/a17.jpg',
                              foodName: 'Beans',
                              amount: 'NGN 1,000',
                            ),
                            SizedBox(width: 25),
                            FoodContainer(
                              width: 200,
                              assetName: 'images/a18.jpg',
                              foodName: 'Beans and Rice',
                              amount: 'NGN 1,500',
                            ),
                            SizedBox(width: 25),
                            FoodContainer(
                              width: 200,
                              assetName: 'images/a19.jpg',
                              foodName: 'Plantain',
                              amount: 'NGN 1,000',
                            ),
                            SizedBox(width: 25),
                            FoodContainer(
                              width: 200,
                              assetName: 'images/a20.jpg',
                              foodName: 'Yam and Stew',
                              amount: 'NGN 1,500',
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          'Categories',
                          style: TextStyle(fontWeight: FontWeight.w900),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    SizedBox(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            FoodCategory(
                              assetName: 'images/a21.jpg',
                              foodName: 'Soups',
                            ),
                            SizedBox(width: 40),
                            FoodCategory(
                              assetName: 'images/a22.jpg',
                              foodName: 'Proteins',
                            ),
                            SizedBox(width: 40),
                            FoodCategory(
                              assetName: 'images/a23.jpg',
                              foodName: 'Fruits',
                            ),
                            SizedBox(width: 40),
                            FoodCategory(
                              assetName: 'images/a17.jpg',
                              foodName: 'Beans',
                            ),
                            SizedBox(width: 40),
                            FoodCategory(
                              assetName: 'images/a12.png',
                              foodName: 'Indomie',
                            ),
                            SizedBox(width: 40),
                            FoodCategory(
                              assetName: 'images/a19.jpg',
                              foodName: 'Plantain',
                            ),
                            SizedBox(width: 40),
                            FoodCategory(
                              assetName: 'images/a20.jpg',
                              foodName: 'Yam',
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
