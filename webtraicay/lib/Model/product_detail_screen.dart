import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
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
  bool isLoadingRecommendations = true;
  String wikiDescription = "Đang tải dữ liệu từ bách khoa toàn thư...";
  bool isWikiLoading = true;

  @override
  void initState() {
    super.initState();
    fetchRecommendations();
    fetchWikiDescription();
  }

  void fetchRecommendations() async {
    setState(() {
      isLoadingRecommendations = true;
    });
    // Call API C# đã fix logic K-NN
    var result = await HttpService.getRecommendations(widget.currentFruit.id);
    setState(() {
      recommendedFruits = result;
      isLoadingRecommendations = false;
    });
  }

  void fetchWikiDescription() async {
    try {
      final query = widget.currentFruit.name.replaceAll(' ', '_');
      final url = Uri.parse(
        'https://vi.wikipedia.org/api/rest_v1/page/summary/$query',
      ); // Dùng tiếng Việt
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          wikiDescription =
              data['extract'] ?? "Không có bài viết chi tiết trên Wiki.";
          isWikiLoading = false;
        });
      } else {
        setState(() {
          wikiDescription =
              "Không tìm thấy bài viết bách khoa toàn thư về '${widget.currentFruit.name}'. Tuy nhiên, bạn có thể tham khảo các thông số phân tích dinh dưỡng thực tế ở bên cạnh.";
          isWikiLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        wikiDescription = "Lỗi kết nối tới Wikipedia.";
        isWikiLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 800;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: Text(
          widget.currentFruit.name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF1B4332),
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1B4332),
        elevation: 0.5,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isDesktop)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 4,
                        child: _buildProductImage(widget.currentFruit.imageUrl),
                      ),
                      const SizedBox(width: 48),
                      Expanded(flex: 6, child: _buildAdvancedProductInfo()),
                    ],
                  )
                else
                  Column(
                    children: [
                      _buildProductImage(widget.currentFruit.imageUrl),
                      const SizedBox(height: 32),
                      _buildAdvancedProductInfo(),
                    ],
                  ),

                const SizedBox(height: 48),
                const Divider(thickness: 1, color: Colors.black12),
                const SizedBox(height: 32),

                // --- PHẦN GỢI Ý CŨ ĐƯỢC UPGRADE BARS MỚI & % GIỐNG NHAU ---
                Row(
                  children: [
                    const Icon(
                      Icons.psychology,
                      color: Color(0xFF2D6A4F),
                      size: 32,
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      "AI Gợi ý: Top 3 trái cây có hồ sơ hương vị tương đồng",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF1B4332),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                isLoadingRecommendations
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFF2D6A4F),
                        ),
                      )
                    : _buildRecommendationsList(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- CÁC HÀM GIAO DIỆN MỚI SHOW FULL THÔNG SỐ DATASET ---

  Widget _buildProductImage(String url) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.asset(
        'assets/images/$url',
        width: double.infinity,
        height: 480,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          height: 480,
          color: const Color(0xFFE9ECEF),
          child: const Center(
            child: Icon(Icons.broken_image, size: 60, color: Colors.grey),
          ),
        ),
      ),
    );
  }

  Widget _buildAdvancedProductInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              widget.currentFruit.name,
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w900,
                color: Color(0xFF212529),
                height: 1.2,
              ),
            ),
            Text(
              "${widget.currentFruit.price.toStringAsFixed(0)} ₫",
              style: const TextStyle(
                color: Color(0xFF2D6A4F),
                fontWeight: FontWeight.w900,
                fontSize: 28,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),

        // BLOCK 1: THÔNG SỐ DINH DƯỠNG (BARS)
        _buildInfoBlock("Phân tích dinh dưỡng thực tế", [
          _buildAttributeBar(
            "Lượng đường (g/100g)",
            widget.currentFruit.sugarG,
            15,
            Colors.orange,
          ),
          const SizedBox(height: 16),
          _buildAttributeBar(
            "Chất xơ (g/100g)",
            widget.currentFruit.fiberGPer100g,
            5,
            Colors.green,
          ),
          const SizedBox(height: 16),
          _buildAttributeBar(
            "Lượng nước (%)",
            widget.currentFruit.waterPercent.toDouble(),
            100,
            Colors.blue,
          ),
        ]),
        const SizedBox(height: 24),

        // BLOCK 2: ĐẶC TRƯNG HƯƠNG VỊ (pH & Taste)
        _buildInfoBlock("Hồ sơ hương vị", [
          Row(
            children: [
              const Text(
                "Hương vị chính: ",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF2D6A4F),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  widget.currentFruit.tasteProfile,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildAttributeBar(
            "Độ pH (Chua -> Ngọt)",
            widget.currentFruit.acidityPH,
            14,
            Colors.yellow.shade800,
          ), // Max pH là 14
        ]),
        const SizedBox(height: 24),

        // BLOCK 3: MÙA VỤ & CHẤT NỔI BẬT (CHIPS)
        _buildInfoBlock("Nguồn gốc & Chất nột bật", [
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _buildInfoChip(
                Icons.calendar_month,
                "Mùa vụ",
                widget.currentFruit.season,
                Colors.purple,
              ),
              _buildInfoChip(
                Icons.flash_on,
                "Vitamin chính",
                widget.currentFruit.topVitamin,
                Colors.red.shade700,
              ),
              _buildInfoChip(
                Icons.fitness_center,
                "Khoáng chất",
                widget.currentFruit.topMineral,
                Colors.deepOrange,
              ),
              _buildInfoChip(
                Icons.local_fire_department,
                "Năng lượng",
                "${widget.currentFruit.calories} Kcal",
                Colors.grey.shade700,
              ),
            ],
          ),
        ]),
        const SizedBox(height: 32),

        const Row(
          children: [
            Icon(Icons.menu_book, color: Colors.grey),
            SizedBox(width: 8),
            Text(
              "Mô tả Wikipedia",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(20),
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFFF1F3F5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: isWikiLoading
              ? const Center(
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Color(0xFF2D6A4F),
                  ),
                )
              : Text(
                  wikiDescription,
                  style: const TextStyle(
                    fontSize: 15,
                    height: 1.6,
                    color: Color(0xFF495057),
                  ),
                ),
        ),
      ],
    );
  }

  Widget _buildInfoBlock(String title, List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.15)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 17,
              color: Color(0xFF1B4332),
            ),
          ),
          const SizedBox(height: 20),
          ...children,
        ],
      ),
    );
  }

  Widget _buildAttributeBar(
    String label,
    double value,
    double maxValue,
    Color color,
  ) {
    return Row(
      children: [
        SizedBox(
          width: 140,
          child: Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              color: Colors.black87,
              fontSize: 14,
            ),
          ),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: (value / maxValue).clamp(0.0, 1.0),
              backgroundColor: Colors.grey[100],
              color: color,
              minHeight: 10,
            ),
          ),
        ),
        SizedBox(
          width: 60,
          child: Text(
            " ${value.toStringAsFixed(1)}",
            textAlign: TextAlign.right,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoChip(
    IconData icon,
    String label,
    String value,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 8),
          Text(
            "$label: ",
            style: TextStyle(
              fontSize: 13,
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendationsList() {
    if (recommendedFruits.isEmpty) {
      return const Text(
        "Không có gợi ý nào.",
        style: TextStyle(color: Colors.grey),
      );
    }

    return SizedBox(
      height: 320,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: recommendedFruits.length,
        itemBuilder: (ctx, i) {
          final fruit = recommendedFruits[i];
          return GestureDetector(
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      ProductDetailScreen(currentFruit: fruit),
                ),
              );
            },
            child: Container(
              width: 220,
              margin: const EdgeInsets.only(right: 24, bottom: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.withOpacity(0.15)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Stack(
                      children: [
                        Image.asset(
                          'assets/images/${fruit.imageUrl}',
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (ctx, err, stack) => Container(
                            color: const Color(0xFFF1F3F5),
                            child: const Center(
                              child: Icon(
                                Icons.broken_image,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 12,
                          right: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1B4332).withOpacity(0.8),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              "${fruit.similarityScore}% giống",
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          fruit.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 10),
                        _buildMiniBarRecommendations(
                          "Đường",
                          fruit.sugarG,
                          15,
                          Colors.orange,
                        ),
                        const SizedBox(height: 6),
                        _buildMiniBarRecommendations(
                          "Chất xơ",
                          fruit.fiberGPer100g,
                          5,
                          Colors.green,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMiniBarRecommendations(
    String label,
    double value,
    double maxValue,
    Color color,
  ) {
    return Row(
      children: [
        SizedBox(
          width: 45,
          child: Text(
            label,
            style: const TextStyle(fontSize: 11, color: Colors.grey),
          ),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: (value / maxValue).clamp(0.0, 1.0),
              backgroundColor: const Color(0xFFF1F3F5),
              color: color,
              minHeight: 6,
            ),
          ),
        ),
        const SizedBox(width: 4),
        Text(
          value.toStringAsFixed(1),
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}
