import "package:flutter/material.dart";
import "package:finanzas_plus_jwt/screens/welcome_screen.dart";

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const FinanzasPlusApp());
}

class FinanzasPlusApp extends StatelessWidget {
  const FinanzasPlusApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Finanzas Plus JWT",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const WelcomeScreen(),
    );
  }
}
