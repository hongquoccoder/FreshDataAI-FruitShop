import 'package:flutter/material.dart';
import 'package:webtraicay/Model/product_detail_screen.dart';
import 'fruit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fruit Shop',
      theme: ThemeData(primarySwatch: Colors.green),
      home: const TestScreen(),
    );
  }
}

class TestScreen extends StatelessWidget {
  const TestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Lấy đúng data tiếng Việt mình đã chốt
    final sampleFruit = Fruit(
      id: 15,
      name: 'Đào',
      price: 45000,
      imageUrl: 'https://cdn.pixabay.com/photo/2016/08/11/08/43/nectarines-1585040_1280.jpg', // Có thể tự thay link ảnh
      tasteProfile: 'Ngọt',
      season: 'Hạ',
    );

    return ProductDetailScreen(currentFruit: sampleFruit);
  }
}