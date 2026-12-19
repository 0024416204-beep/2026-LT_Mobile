import 'package:flutter/material.dart';

void main() {
  runApp(const ProfileCardApp());
}

class ProfileCardApp extends StatelessWidget {
  const ProfileCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFF0F4C5C),
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircleAvatar(
                    radius: 52,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.person,
                      size: 58,
                      color: Color(0xFF0F4C5C),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Ngân',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'CNTT • Thực tập sinh Tester',
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.white70,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Card(
                    child: ListTile(
                      leading: Icon(Icons.school, color: Color(0xFF0F4C5C)),
                      title: Text('Trường Đại học Đồng Tháp'),
                      subtitle: Text('Khoa Công nghệ và kỹ thuật'),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Card(
                    child: ListTile(
                      leading: Icon(Icons.code, color: Color(0xFF0F4C5C)),
                      title: Text('github.com/0024416204-beep'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}