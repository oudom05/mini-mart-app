import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class ProductCrudPage extends StatefulWidget {
  const ProductCrudPage({super.key});

  @override
  State<ProductCrudPage> createState() => _ProductCrudPageState();
}

class _ProductCrudPageState extends State<ProductCrudPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      body: const Center(
        child: Text(
          'ໜ້າຈັດການສິນຄ້າ (ເພີ່ມ / ແກ້ໄຂ / ລົບ)',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: ເປີດ Dialog/Form ເພີ່ມສິນຄ້າ
        },
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}