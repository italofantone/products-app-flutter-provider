import 'package:flutter/material.dart';

class ListProductTile extends StatelessWidget {
  final String image;
  final String name;
  final double price;
  final void Function() onPressed;

  const ListProductTile({
    super.key,
    required this.image,
    required this.name,
    required this.price,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.asset(
        image,
        width: 70,
      ),
      title: Text(
        name,
        style: TextStyle(
          fontSize: 18, 
          fontWeight: FontWeight.bold,
        ),
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        '\$ $price',
        style: TextStyle(fontSize: 16),
      ),
      trailing: IconButton(
        icon: Icon(Icons.remove_circle),
        onPressed: onPressed,
      ),
    );
  }
}