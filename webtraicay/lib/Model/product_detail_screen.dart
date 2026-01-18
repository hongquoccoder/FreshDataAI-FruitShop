import 'package:flutter/material.dart';
import 'http_service.dart';
import 'package:webtraicay/fruit.dart';

class ProductDetailScreen extends StatefulWidget {
  final Fruit currentFruit;
  const ProductDetailScreen({super.key, required this.currentFruit});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  List<Fruit> recommendedFruits = [];

  @override
  void initState() {
    super.initState();
    fetchRecommendations();
  }

  void fetchRecommendations() async {

    var result = await HttpService.getRecommendations(widget.currentFruit.id);
    setState(() {
      recommendedFruits = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.currentFruit.name)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. Ảnh và thông tin chính
            Image.network(widget.currentFruit.imageUrl),
            Text("Giá: ${widget.currentFruit.price} đ"),
            
            const Divider(),
            
            // 2. Phần Gợi ý (Content-based Filtering)
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text("Sản phẩm tương tự (Gợi ý cho bạn)", 
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            
            SizedBox(
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: recommendedFruits.length,
                itemBuilder: (ctx, i) {
                  final fruit = recommendedFruits[i];
                  return Card(
                    child: Column(
                      children: [
                        Text(fruit.name),
                        // Bấm vào đây lại mở ra trang chi tiết mới
                      ],
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}