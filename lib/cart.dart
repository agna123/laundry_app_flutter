
import 'package:flutter/material.dart';
import 'package:laundry_app/cart_provider.dart';
import 'package:laundry_app/pickup.dart';
import 'package:provider/provider.dart';

class Cart_Screen extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Your Cart")),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: cart.items.values.map((item) {
                return ListTile(
                  title: Text("${item.name} x ${item.quantity}"),
                  trailing: Text("₹${item.price * item.quantity}"),
                );
              }).toList(),
            ),
          ),

          const Text("When do you need your delivery?"),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              deliveryBtn(context, "3 Days", 0),
              deliveryBtn(context, "2 Days", 50),
              deliveryBtn(context, "1 Day", 70),
            ],
          ),

          const SizedBox(height: 10),

          Text("Total Amount: ₹${cart.totalAmount}",
              style: const TextStyle(fontSize: 18)),

          const SizedBox(height: 10),

          ElevatedButton(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                builder: (_) => addressSheet(context),
              );
            },
            child: const Text("Add Address & Slot"),
          ),
        ],
      ),
    );
  }

  Widget deliveryBtn(BuildContext context, String title, int charge) {
    return ElevatedButton(
      onPressed: () =>
          Provider.of<CartProvider>(context, listen: false)
              .setDelivery(charge),
      child: Text("$title (+₹$charge)"),
    );
  }

  Widget addressSheet(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text("Saved Address"),
          const ListTile(
            leading: Icon(Icons.home),
            title: Text("Home"),
            subtitle: Text("kokkat Building,thrissur,kerala"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => Pickup()),
              );
            },
            child: const Text("Proceed"),
          ),
        ],
      ),
    );
  }
}