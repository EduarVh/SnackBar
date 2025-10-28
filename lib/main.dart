import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const TojiScreen(),
    );
  }
}

class TojiScreen extends StatelessWidget {
  const TojiScreen({super.key});

  void _showChambaMessage(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Alguien dijo chamba'),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        elevation: 8,
      ),
    );
  }

  Widget buildTojiImage(BuildContext context) {
    return GestureDetector(
      onTap: () => _showChambaMessage(context),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.asset(
          'assets/images/toji.png',
          width: 220,
          height: 220,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            buildTojiImage(context),
            const SizedBox(height: 30),
            buildTojiImage(context),
          ],
        ),
      ),
    );
  }
}