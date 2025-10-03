import 'package:flutter/material.dart';

class Reusabale_Button extends StatelessWidget {
  const Reusabale_Button({
    super.key,
    required this.buttonText,
    required this.onPressed,
    required this.backgroudcolor,
    required this.foregroundcolor,
  });

  final String buttonText;
  final Color backgroudcolor;
  final Color foregroundcolor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        fixedSize: Size(350, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(10),
        ),
        backgroundColor: backgroudcolor,
        foregroundColor: foregroundcolor,
      ),
      onPressed: onPressed,
      child: Text(buttonText),
    );
  }
}

class Textformfield extends StatelessWidget {
  const Textformfield({
    super.key,
    required this.labelText,
    required this.validator,
    required this.controller,
  });

  final String labelText;
  final String? Function(String?)? validator;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        label: Text(labelText),
        filled: true,
        fillColor: Colors.grey[300],
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10.0)),
      ),
      validator: validator,
    );
  }
}

class FoodContainer extends StatelessWidget {
  const FoodContainer({
    super.key,
    required this.assetName,
    required this.foodName,
    required this.amount,
    required this.width
  });

  final String assetName;
  final String foodName;
  final String amount;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.0),
        color: Colors.grey[250],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15.0),
            child: Image(image: AssetImage(assetName)),
          ),
          SizedBox(height: 5),
          Text(foodName, style: TextStyle(fontSize: 15, color: Colors.black)),
          SizedBox(height: 2),
          Text(amount, style: TextStyle(color: Colors.green, fontSize: 15)),
        ],
      ),
    );
  }
}

class FoodCategory extends StatelessWidget {
  const FoodCategory({
    super.key,
    required this.assetName,
    required this.foodName,
  });

  final String assetName;
  final String foodName;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.0),
        color: Colors.grey[250],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15.0),
            child: Image(image: AssetImage(assetName)),
          ),
          SizedBox(height: 5),
          Text(foodName, style: TextStyle(fontSize: 10, color: Colors.black)),
        ],
      ),
    );
  }
}
