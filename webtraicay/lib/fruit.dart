class Fruit {
  final int id;
  final String name;
  final double price;
  final String imageUrl;

  // Các thuộc tính mới khớp 100% với Dataset và C# Model
  final double sugarG;
  final int calories;
  final double acidityPH;
  final String season;
  final String topVitamin;
  final String topMineral;
  final int waterPercent;
  final double fiberGPer100g;
  final String tasteProfile;

  // Thuộc tính bổ sung khi nhận dữ liệu K-NN (% giống nhau)
  final double similarityScore;

  Fruit({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.sugarG,
    required this.calories,
    required this.acidityPH,
    required this.season,
    required this.topVitamin,
    required this.topMineral,
    required this.waterPercent,
    required this.fiberGPer100g,
    required this.tasteProfile,
    this.similarityScore = 0.0, // Mặc định là 0
  });

  // Hàm chuyển đổi JSON từ API C# thành Object Fruit trong Flutter
  factory Fruit.fromJson(Map<String, dynamic> json) {
    return Fruit(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      imageUrl: json['imageUrl'] ?? '',
      // Map các thông số mới, handle null cẩn thận
      sugarG: (json['sugarG'] ?? 0.0).toDouble(),
      calories: json['calories'] ?? 0,
      acidityPH: (json['acidityPH'] ?? 0.0).toDouble(),
      season: json['season'] ?? '',
      topVitamin: json['topVitamin'] ?? '',
      topMineral: json['topMineral'] ?? '',
      waterPercent: json['waterPercent'] ?? 0,
      fiberGPer100g: (json['fiberGPer100g'] ?? 0.0).toDouble(),
      tasteProfile: json['tasteProfile'] ?? '',
      // Nhận điểm số giống nhau nếu API gợi ý trả về
      similarityScore: (json['similarityScore'] ?? 0.0).toDouble(),
    );
  }
}
