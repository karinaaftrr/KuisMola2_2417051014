import 'dart:convert';
import 'dart:developer' as developer;

import 'package:http/http.dart' as http;

import '../models/user_model.dart';

class UserService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com/users';

  Future<List<User>> getUsers() async {
    try {
      final response = await http.get(
        Uri.parse(baseUrl),
        headers: {'Accept': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonData =
            jsonDecode(response.body) as List<dynamic>;
        final users = jsonData
            .map((item) => User.fromJson(item as Map<String, dynamic>))
            .toList();
        developer.log(
          'Berhasil mengambil ${users.length} data pengguna dari API',
          name: 'UserService',
        );
        return users;
      } else {
        final message =
            'Gagal memuat pengguna (Kode Status: ${response.statusCode})';
        developer.log(
          message,
          name: 'UserService',
          level: 1000,
        );
        throw Exception(message);
      }
    } catch (e, stackTrace) {
      developer.log(
        'Gagal mengambil data pengguna: $e',
        name: 'UserService',
        error: e,
        stackTrace: stackTrace,
        level: 1000,
      );
      if (e is Exception) {
        rethrow;
      }
      throw Exception('Terjadi kesalahan jaringan: $e');
    }
  }
}
