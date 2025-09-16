import 'package:flutter/material.dart';

class ProductTile extends StatelessWidget {
  final String name;
  final double price;
  final String image;

  const ProductTile({
    super.key,
    required this.name,
    required this.price,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Column(        
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Image.asset(
            image,
            fit: BoxFit.contain,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          name,
          style: TextStyle(fontSize: 12),
          overflow: TextOverflow.ellipsis,
        ),
        
        const SizedBox(height: 4),

        MaterialButton(
          onPressed: () => {},
          color: Colors.black,
          child: Text(
            '\$ ${price.toString()}', 
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        )
      ],
    );
  }
}
