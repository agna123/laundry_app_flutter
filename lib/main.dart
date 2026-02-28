import 'package:flutter/material.dart';
import 'package:laundry_app/cart_provider.dart';
import 'package:laundry_app/homepage.dart';
import 'package:laundry_app/pickup_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => PickupProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home:  Home_screen(),
      ),
    );
  }
}