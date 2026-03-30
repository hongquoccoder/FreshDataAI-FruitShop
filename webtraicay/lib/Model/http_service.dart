import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:webtraicay/fruit.dart';

class HttpService {
  // IP Local máy bạn, nhớ bật Backend C# trước nhé
  static const String baseUrl = 'http://localhost:5126/api';

  // Lấy toàn bộ 39 trái cây
  static Future<List<Fruit>> getAllProducts() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/Products'));
      if (response.statusCode == 200) {
        List<dynamic> body = jsonDecode(response.body);
        // Map data mới vào model Fruit mới
        return body.map((dynamic item) => Fruit.fromJson(item)).toList();
      } else {
        return [];
      }
    } catch (e) {
      print("Lỗi call API GetAll: $e");
      return [];
    }
  }

  // Lấy Gợi ý AI (đã fix C# trả về % giống nhau)
  static Future<List<Fruit>> getRecommendations(int id) async {
    try {
      // Gọi API recommend đã fix lỗi K-NN
      final response = await http.get(
        Uri.parse('$baseUrl/Products/recommend/$id'),
      );
      if (response.statusCode == 200) {
        List<dynamic> body = jsonDecode(response.body);
        // Map data mới, trong này sẽ có similarityScore
        return body.map((dynamic item) => Fruit.fromJson(item)).toList();
      } else {
        return [];
      }
    } catch (e) {
      print("Lỗi call API Recommend: $e");
      return [];
    }
  }
}
