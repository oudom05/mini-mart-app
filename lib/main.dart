import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/mini_mart_provider.dart';
import 'providers/auth_provider.dart';
import 'screens/login_screen.dart';
import 'screens/main_tab_layout.dart';

void main() {
  runApp(
    // 💡 1. ໃຊ້ MultiProvider ເພື່ອລົງທະບຽນ Provider ທັງສອງໂຕ
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MiniMartProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()), // 👈 ເພີ່ມໂຕນີ້!
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Coffee POS System',
      theme: ThemeData(
        primarySwatch: Colors.brown,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
          dividerTheme: const DividerThemeData(
            color: Colors.transparent,
            space: 0,
            thickness: 0,
         ),
      ),
      // 💡 2. ໃຊ້ Consumer<AuthProvider> ເຊັກການ Login
      home: Consumer<AuthProvider>(
        builder: (context, auth, child) {
          // ຖ້າ Login ແລ້ວ ➔ ໄປໜ້າ POS (MainTabLayout)
          // ຖ້າຍັງ ➔ ໄປໜ້າ LoginScreen
          if (auth.isLoggedIn) {
            return const MainTabLayout();
          }
          return const LoginScreen();
        },
      ),
    );
  }
}