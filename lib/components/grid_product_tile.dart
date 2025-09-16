import 'package:flutter/material.dart';

class GridProductTile extends StatelessWidget {
  final String name;
  final double price;
  final String image;
  final void Function() onPressed;

  const GridProductTile({
    super.key,
    required this.name,
    required this.price,
    required this.image,
    required this.onPressed,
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
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          overflow: TextOverflow.ellipsis,
        ),
        
        const SizedBox(height: 4),

        MaterialButton(
          onPressed: onPressed,
          color: Colors.black,
          child: Text(
            '\$ ${price.toString()}', 
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        )
      ],
    );
  }
}
