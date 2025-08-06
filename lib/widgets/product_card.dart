import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final String title;
  final double price;
  final String image;
  final Color backgroundColor;

  const ProductCard({
    super.key,
    required this.title,
    required this.price,
    required this.image,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        // color: Color.fromRGBO(216, 240, 253, 6),
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),

      margin: EdgeInsets.all(10.0),
      padding: EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          SizedBox(height: 5.0),
          Text('\$$price', style: Theme.of(context).textTheme.bodySmall),
          SizedBox(height: 5.0),
          Center(child: Image.asset(image, height: 400.0)),
        ],
      ),
    );
  }
}
