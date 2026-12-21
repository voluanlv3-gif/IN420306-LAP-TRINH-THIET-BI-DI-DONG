import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static Future<String?> getRandomFact() async {
    final Uri url = Uri.parse('https://catfact.ninja/fact');

    final http.Response response = await http.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      return data['fact']?.toString();
    } else {
      throw Exception('Không thể tải dữ liệu (Mã lỗi: ${response.statusCode})');
    }
  }

  static Future<Map<String, dynamic>> registerAPI({
    required String name,
    required String email,
    required String password,
  }) async {
    final Uri url =
        Uri.parse('http://restapi.adequateshop.com/api/authaccount/registration');

    try {
      final http.Response response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': name,
          'email': email,
          'password': password,
        }),
      );

      final Map<String, dynamic> data = jsonDecode(response.body);
      if (response.statusCode == 200 && data['code'] == 0) {
        return {'success': true, 'message': data['message'] ?? 'Đăng ký thành công'};
      }
      return {
        'success': false,
        'message': data['message'] ?? 'Đăng ký thất bại (Mã: ${response.statusCode})',
      };
    } catch (e) {
      return {'success': false, 'message': 'Lỗi kết nối mạng: $e'};
    }
  }

  static Future<Map<String, dynamic>> loginAPI({
    required String email,
    required String password,
  }) async {
    final Uri url =
        Uri.parse('http://restapi.adequateshop.com/api/authaccount/login');

    try {
      final http.Response response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      final Map<String, dynamic> data = jsonDecode(response.body);
      if (response.statusCode == 200 && data['code'] == 0) {
        return {'success': true, 'message': data['message'] ?? 'Đăng nhập thành công'};
      }
      return {
        'success': false,
        'message': data['message'] ?? 'Đăng nhập thất bại (Mã: ${response.statusCode})',
      };
    } catch (e) {
      return {'success': false, 'message': 'Lỗi kết nối mạng: $e'};
    }
  }
}
