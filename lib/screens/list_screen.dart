import 'package:flutter/material.dart';
import 'package:products/components/grid_product_tile.dart';
import 'package:products/providers/cart.dart';
import 'package:products/screens/cart_screen.dart';
import 'package:provider/provider.dart';

class ListScreen extends StatelessWidget {
  const ListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome to our product list',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.normal,
                ),
              ),
              Text(
                'Shop our wide selection of Kindle devices',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
        
              const SizedBox(height: 12),
              const Divider(thickness: 0.1, color: Colors.black),
              const SizedBox(height: 12),
        
              Expanded(
                child: Consumer<Cart>(
                  builder: (context, value, child) {
                    return GridView.builder(
                      itemCount: value.items.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 24,
                        childAspectRatio: 2/3,
                      ), 
                      itemBuilder: (context, index) {
                        return GridProductTile(
                          name: value.items[index].name,
                          price: value.items[index].price,
                          image: value.items[index].image,
                          onPressed: () => value.addToCart(value.items[index])
                        );
                      }
                    );
                  }
                )
              )
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context, 
          MaterialPageRoute(
            builder: (context) => const CartScreen(),
          ),
        ),
        backgroundColor: Colors.black,
        child: Icon(Icons.shopping_bag, color: Colors.white),
      ),
    );
  }
}