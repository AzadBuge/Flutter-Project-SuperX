import 'package:flutter/material.dart';
import 'package:interior_designer/interior_booking.dart';
import 'package:interior_designer/interior_cart.dart';
import 'package:interior_designer/interior_dash.dart';
import 'package:interior_designer/interior_searchbar.dart';
import 'package:interior_designer/interior_states.dart';

// Paste the DesignerDashboardPage class code here (from previous answer)

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Designer Dashboard',
      theme: ThemeData(
        primarySwatch: Colors.brown,
        fontFamily: "Roboto",
      ),
      home: CartPage(),
    );
  }
}
