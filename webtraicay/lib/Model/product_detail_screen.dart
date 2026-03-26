import 'package:flutter/material.dart';
// import 'http_service.dart'; // Mở comment này khi fen đã có file API
import 'package:webtraicay/fruit.dart';

class ProductDetailScreen extends StatefulWidget {
  final Fruit currentFruit;
  const ProductDetailScreen({super.key, required this.currentFruit});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  List<Fruit> recommendedFruits = [];
  bool isLoading = true; // Thêm trạng thái loading cho chuyên nghiệp

  @override
  void initState() {
    super.initState();
    fetchRecommendations();
  }

  void fetchRecommendations() async {
    // Tạm thời comment API lại để test UI, khi nào có C# thì mở ra
    /*
    var result = await HttpService.getRecommendations(widget.currentFruit.id);
    setState(() {
      recommendedFruits = result;
      isLoading = false;
    });
    */
    
    // Dữ liệu giả lập để test UI trước khi nối C#
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      recommendedFruits = [
        Fruit(id: 17, name: 'Mơ', price: 25000, imageUrl: 'https://cdn.pixabay.com/photo/2017/07/20/18/40/apricots-2523272_1280.jpg', tasteProfile: 'Ngọt', season: 'Xuân', similarityScore: 89.5),
        Fruit(id: 30, name: 'Đào trơn', price: 30000, imageUrl: 'https://cdn.pixabay.com/photo/2016/08/11/08/43/nectarines-1585040_1280.jpg', tasteProfile: 'Ngọt', season: 'Hạ', similarityScore: 82.1),
      ];
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.currentFruit.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // Căn lề trái
          children: [
            // 1. Ảnh và thông tin chính
            Center(child: Image.network(widget.currentFruit.imageUrl, height: 250, fit: BoxFit.cover)),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Giá: ${widget.currentFruit.price} VNĐ", style: const TextStyle(fontSize: 20, color: Colors.red, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  // Mẹo ăn điểm: Hiển thị các đặc trưng mà thuật toán dùng để quét
                  Row(
                    children: [
                      Chip(label: Text('Vị: ${widget.currentFruit.tasteProfile}'), backgroundColor: Colors.orange.shade100),
                      const SizedBox(width: 8),
                      Chip(label: Text('Mùa: ${widget.currentFruit.season}'), backgroundColor: Colors.green.shade100),
                    ],
                  ),
                ],
              ),
            ),
            
            const Divider(thickness: 2),
            
            // 2. Phần Gợi ý (Content-based Filtering)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text("Sản phẩm tương tự (Dựa trên nội dung)", 
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue)),
            ),
            
            isLoading 
              ? const Center(child: CircularProgressIndicator()) // Hiển thị vòng xoay khi đang gọi API
              : SizedBox(
                  height: 220, // Tăng chiều cao để chứa thêm phần text
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    scrollDirection: Axis.horizontal,
                    itemCount: recommendedFruits.length,
                    itemBuilder: (ctx, i) {
                      final fruit = recommendedFruits[i];
                      return GestureDetector(
                        onTap: () {
                          // Bấm vào trái cây gợi ý -> Push sang màn hình chi tiết mới
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => ProductDetailScreen(currentFruit: fruit)),
                          );
                        },
                        child: Card(
                          elevation: 3,
                          child: Container(
                            width: 140,
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                Image.network(fruit.imageUrl, height: 100, fit: BoxFit.cover),
                                const SizedBox(height: 8),
                                Text(fruit.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                                // Điểm nhấn Data Mining: Hiển thị % giống nhau
                                Text("Giống ${fruit.similarityScore}%", style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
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