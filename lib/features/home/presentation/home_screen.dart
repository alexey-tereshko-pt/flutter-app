import 'package:flutter/material.dart';

import 'widgets/counter_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [const SizedBox(height: 24), const CounterSection()],
        ),
      ),
    );
  }
}
