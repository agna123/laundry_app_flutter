
import 'package:flutter/material.dart';
import 'package:laundry_app/cart.dart';
import 'package:laundry_app/cart_provider.dart';
import 'package:provider/provider.dart';

class Wash_Fold extends StatelessWidget {


  final List<Map<String, dynamic>> items = const [
    {"name": "Shirt", "price": 40},
    {"name": "T-Shirt", "price": 40},
    {"name": "Blouse", "price": 40},
    {"name": "Hoodie", "price": 40},
    {"name": "Vest", "price": 40},
  ];

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Wash & Fold")),
      body: ListView(
        children: items.map((item) {
          return ListTile(
            title: Text(item['name']),
            subtitle: Text("₹${item['price']}/piece"),
            trailing: ElevatedButton(
              onPressed: () {
                cart.addItem(item['name'], item['price']);
              },
              child: const Text("Add"),
            ),
          );
        }).toList(),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: cart.totalItems == 0
              ? null
              : () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) =>  Cart_Screen()),
          ),
          child: Text(
              "${cart.totalItems} items | ₹${cart.itemsTotal} | Go to Cart"),
        ),
      ),
    );
  }
}