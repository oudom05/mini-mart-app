import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/mini_mart_provider.dart'; // ກວດເບິ່ງຊື່ຟາຍ provider ຂອງເຈົ້າໃຫ້ຖືກຕ້ອງ
import 'screens/main_tab_layout.dart'; // ຫຼື ໜ້າຫຼັກຂອງເຈົ້າ

void main() {
  runApp(
    // 💡 ຕ້ອງມີໂຕນີ້ຄອບໄວ້ທາງເທິງສຸດຂອງ App!
    ChangeNotifierProvider(
      create: (context) => MiniMartProvider(),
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
        useMaterial3: false,
      ),
      home: const MainTabLayout(), // ຫຼື ໜ້າ Screen ຫຼັກຂອງເຈົ້າ
    );
  }
}