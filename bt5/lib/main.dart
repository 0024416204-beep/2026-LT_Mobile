import 'package:flutter/material.dart';
import 'screens/user_list_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const Lab5App());
}

class Lab5App extends StatelessWidget {
  const Lab5App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: const UserListScreen(),
    );
  }
}