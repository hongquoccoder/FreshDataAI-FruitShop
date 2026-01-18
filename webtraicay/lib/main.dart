import 'package:flutter/material.dart';
import 'fruit.dart'; // <--- Sửa dòng này (Bỏ đoạn package:webtraicay... đi)
import 'Model/product_detail_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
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
    // Giả lập dữ liệu 1 trái cây đang xem (Ví dụ: Xoài Cát - ID phải khớp với DB)
    // Nếu fen đã chạy lệnh SQL insert mẫu tui đưa, thì ID 2 là Xoài Cát
    final sampleFruit = Fruit(
      id: 1,
      name: 'Yellow Peach',
      price: 20000,
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9e/Autumn_Red_peaches.jpg/640px-Autumn_Red_peaches.jpg',
    );

    // Mở ngay màn hình chi tiết để test tính năng Gợi ý
    return ProductDetailScreen(currentFruit: sampleFruit);
  }
}
