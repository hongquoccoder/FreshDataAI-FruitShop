class Fruit {
  final int id;
  final String name;
  final String imageUrl;
  final double price;
  
  // Thêm các trường đặc trưng để show lên UI
  final String tasteProfile; 
  final String season;
  
  // Trọng tâm Data Mining: Điểm tương đồng (%)
  final double similarityScore; 

  Fruit({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.price,
    this.tasteProfile = '', // Gán mặc định rỗng để tránh lỗi
    this.season = '',
    this.similarityScore = 0.0, 
  });

  factory Fruit.fromJson(Map<String, dynamic> json) {
    return Fruit(
      id: json['id'],
      name: json['name'] ?? '',
      imageUrl: json['imageUrl'] ?? 'https://via.placeholder.com/150', // Ảnh mặc định nếu lỗi
      price: double.tryParse(json['price'].toString()) ?? 0.0,
      
      // Map thêm dữ liệu từ backend (chữ phải khớp với JSON của C# trả về)
      tasteProfile: json['tasteProfile'] ?? '',
      season: json['season'] ?? '',
      
      // Backend C# sẽ trả về trường này khi gọi API gợi ý
      similarityScore: double.tryParse(json['similarityScore'].toString()) ?? 0.0, 
    );
  }
}