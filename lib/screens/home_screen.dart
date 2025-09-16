import 'dart:math';

import 'package:flutter/material.dart';
import 'package:products/screens/list_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final Random _random = Random();

  @override
  Widget build(BuildContext context) {
    int imageNumber = _random.nextInt(6) + 1; 
    
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(24.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Image.asset('assets/images/kindle_$imageNumber.jpg'),
            const SizedBox(height: 20),

            Text(
              'My Store is the best place to discover and buy new Kindle devices',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 10),

            Text(
              'Find the perfect Kindle for you',
              style: TextStyle(
                fontSize: 12,
              ),
              textAlign: TextAlign.center,
            ),

            const Spacer(),

            GestureDetector(
              onTap: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ListScreen()),
              ),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Shop Now',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const Spacer(),
          ],
        )
      ),
    );
  }
}