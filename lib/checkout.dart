
import 'package:flutter/material.dart';
import 'package:laundry_app/cart_provider.dart';
import 'package:laundry_app/homepage.dart';
import 'package:laundry_app/pickup_provider.dart';
import 'package:provider/provider.dart';

class Checkout extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    final pickup = Provider.of<PickupProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Checkout")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text("Pickup Date: ${pickup.selectedDate ?? "-"}"),
            Text("Pickup Time: ${pickup.selectedTime ?? "-"}"),

            const SizedBox(height: 10),

            Text("Total: ₹${cart.totalAmount}"),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child: const Text("Proceed to Pay"),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Order placed successfully"),
                    ),
                  );

                  cart.clearCart();
                  pickup.clearPickup();

                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => Home_screen()),
                        (_) => false,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}