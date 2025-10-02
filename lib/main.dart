import 'package:flutter/material.dart';
import 'package:portfolio/portfolio/screens/portfolio_widgets.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const PortfolioPage(),
    );
  }
}
