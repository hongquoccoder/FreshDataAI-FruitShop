import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:webtraicay/fruit.dart';

class HttpService {
  // Đổi localhost thành IP cụ thể nếu chạy máy thật.
  // Nếu chạy máy ảo Android thì dùng 10.0.2.2, iOS thì dùng localhost
static const String baseUrl = "http://localhost:5126/api";

  // Hàm static để gọi thẳng không cần new HttpService()
  static Future<List<Fruit>> getRecommendations(int id) async {
    final url = Uri.parse('$baseUrl/products/recommend/$id');

    try {
      print("Đang gọi API: $url"); // Log để debug
      final response = await http.get(url);

      if (response.statusCode == 200) {
        // Parse dữ liệu JSON trả về thành List<Fruit>
        List<dynamic> body = jsonDecode(response.body);
        List<Fruit> fruits = body
            .map((dynamic item) => Fruit.fromJson(item))
            .toList();
        return fruits;
      } else {
        print("Lỗi server: ${response.statusCode}");
        return []; // Trả về rỗng nếu lỗi
      }
    } catch (e) {
      print("Lỗi kết nối: $e");
      return []; // Trả về rỗng nếu exception
    }
  }
}
