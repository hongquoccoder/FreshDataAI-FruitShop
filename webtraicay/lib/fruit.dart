class Fruit {
  final int id;
  final String name;
  final String imageUrl;
  final double price;

  Fruit({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.price,
  });

  factory Fruit.fromJson(Map<String, dynamic> json) {
    return Fruit(
      id: json['id'],
      name: json['name'],
      imageUrl: json['imageUrl'], 
      price: double.parse(json['price'].toString()),
    );
  }
}
