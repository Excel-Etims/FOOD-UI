import 'package:flutter/material.dart';


class MenuItem {
  final String name;
  final double price;
  bool isSelected;

  MenuItem({
    required this.name,
    required this.price,
    this.isSelected = false,
  });
}

class MenuLists extends StatefulWidget {
  const MenuLists({super.key});

  @override
  State<MenuLists> createState() => _MenuListsState();
}

class _MenuListsState extends State<MenuLists> {
  final List<MenuItem> _menulists = [
    MenuItem(name: 'Plantain', price: 200.00),
    MenuItem(name: 'Rice', price: 500.00),
    MenuItem(name: 'Garri', price: 100.00),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Menu List")),
      body: ListView.builder(
        itemCount: _menulists.length,
        itemBuilder: (context, index) {
          final item = _menulists[index];
          return ListTile(
            title: Text("${item.name} - ₦${item.price.toStringAsFixed(2)}"),
            leading: Checkbox(
              value: item.isSelected,
              onChanged: (bool? value) {
                setState(() {
                  item.isSelected = value ?? false;
                });
              },
            ),
          );
        },
      ),
    );
  }
}
