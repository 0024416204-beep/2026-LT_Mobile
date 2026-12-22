import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ApiResult {
  final bool success;
  final String message;

  const ApiResult({required this.success, required this.message});
}

class ApiService {
  // GET giữ nguyên theo đề cương
  static Future<String?> getRandomFact() async {
    final uri = Uri.parse('https://catfact.ninja/fact');
    final response = await http.get(uri).timeout(const Duration(seconds: 12));

    if (response.statusCode != 200) {
      throw HttpException('Lỗi máy chủ (${response.statusCode})');
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    return decoded['fact']?.toString();
  }

  // POST Đăng ký -> reqres.in
  static Future<ApiResult> registerAPI({
    required String name,
    required String email,
    required String password,
  }) async {
    final url = Uri.parse('https://reqres.in/api/register');
    return _postAuth(
      url: url,
      body: {
        'email': email.trim(),
        'password': password,
      },
      fallbackSuccess: 'Đăng ký thành công',
    );
  }

  // POST Đăng nhập -> reqres.in
  static Future<ApiResult> loginAPI({
    required String email,
    required String password,
  }) async {
    final url = Uri.parse('https://reqres.in/api/login');
    return _postAuth(
      url: url,
      body: {
        'email': email.trim(),
        'password': password,
      },
      fallbackSuccess: 'Đăng nhập thành công',
    );
  }

  static Future<ApiResult> _postAuth({
    required Uri url,
    required Map<String, dynamic> body,
    required String fallbackSuccess,
  }) async {
    try {
      final response = await http
          .post(
        url,
        headers: const {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      )
          .timeout(const Duration(seconds: 12));

      Map<String, dynamic>? data;
      try {
        final raw = jsonDecode(response.body);
        if (raw is Map<String, dynamic>) data = raw;
      } catch (_) {}

      final token = data?['token']?.toString();
      final error = data?['error']?.toString();

      if (response.statusCode == 200 && (token != null || error == null)) {
        return ApiResult(
          success: true,
          message: token != null ? '$fallbackSuccess (token: $token)' : fallbackSuccess,
        );
      }

      return ApiResult(
        success: false,
        message: error ?? 'Xác thực thất bại (${response.statusCode})',
      );
    } on SocketException {
      return const ApiResult(
        success: false,
        message: 'Không có kết nối internet hoặc không thể tới máy chủ.',
      );
    } on TimeoutException {
      return const ApiResult(
        success: false,
        message: 'Yêu cầu quá thời gian chờ (timeout).',
      );
    } catch (e) {
      return ApiResult(success: false, message: 'Lỗi kết nối: $e');
    }
  }
}