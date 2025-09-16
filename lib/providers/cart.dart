import 'package:flutter/material.dart';
import 'package:products/models/product.dart';

class Cart extends ChangeNotifier {
  final List<Product> _items = [
    Product(
      name: 'Kindle Basic',
      price: 79.99,
      image: 'assets/images/kindle_1.jpg',
    ),
    Product(
      name: 'Kindle Paperwhite',
      price: 129.99,
      image: 'assets/images/kindle_2.jpg',
    ),
    Product(
      name: 'Kindle Oasis',
      price: 249.99,
      image: 'assets/images/kindle_3.jpg',
    ),
    Product(
      name: 'Kindle Kids Edition',
      price: 109.99,
      image: 'assets/images/kindle_4.jpg',
    ),
    Product(
      name: 'Kindle Voyage',
      price: 199.99,
      image: 'assets/images/kindle_5.jpg',
    ),
    Product(
      name: 'Kindle Scribe',
      price: 339.99,
      image: 'assets/images/kindle_6.jpg',
    ),
  ];

  List<Product> get items => _items;
}