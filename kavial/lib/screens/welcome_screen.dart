import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const Image(
            image: AssetImage('assets/images/trafic.png'),
            fit: BoxFit.cover,
          ),
          // ... resto del código del WelcomeScreen
        ],
      ),
    );
  }
}
