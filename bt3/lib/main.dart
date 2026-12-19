import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/container_dimension_controller.dart';
import 'pages/page1.dart';
import 'pages/page2.dart';
import 'pages/page3.dart';

void main() {
  runApp(const Lab3App());
}

class Lab3App extends StatelessWidget {
  const Lab3App({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ContainerDimensionController(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
        initialRoute: '/',
        routes: {
          '/': (_) => const Page1(),
          '/second': (_) => const Page2(),
          '/third': (_) => const Page3(),
        },
      ),
    );
  }
}