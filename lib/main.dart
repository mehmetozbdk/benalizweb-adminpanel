import 'package:flutter/material.dart';
import 'theme/admin_theme.dart';
import 'screens/login/login_page.dart';

void main() {
  runApp(const BenAlizAdminApp());
}

class BenAlizAdminApp extends StatelessWidget {
  const BenAlizAdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BenAliz Admin',
      debugShowCheckedModeBanner: false,
      theme: AdminTheme.theme,
      home: const LoginPage(),
    );
  }
}
