import 'dart:convert';
import 'package:http/http.dart' as http;

class Mahasiswa {
  final String id;
  final String name;
  final String username;
  final String email;
  final String phone;

  Mahasiswa({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.phone,
  });

  factory Mahasiswa.fromJson(
    Map<String, dynamic> json,
  ) {
    return Mahasiswa(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
    );
  }
}

class ApiService {

  static const String _baseUrl =
      'https://69fd298a30ad0a6fd1c08153.mockapi.io';

  // GET DATA
  static Future<List<Mahasiswa>>
      fetchMahasiswa() async {

    final response = await http.get(
      Uri.parse('$_baseUrl/Mahasiswa'),
    );

    if (response.statusCode == 200) {

      final List data =
          jsonDecode(response.body);

      return data
          .map(
            (e) => Mahasiswa.fromJson(e),
          )
          .toList();

    } else {

      throw Exception(
        'Gagal mengambil data',
      );
    }
  }

  // POST DATA
  static Future<void> tambahMahasiswa({
    required String nama,
    required String username,
    required String email,
    required String telepon,
  }) async {

    final response = await http.post(
      Uri.parse('$_baseUrl/Mahasiswa'),

      headers: {
        'Content-Type':
            'application/json',
      },

      body: jsonEncode({
        'name': nama,
        'username': username,
        'email': email,
        'phone': telepon,
      }),
    );

    if (response.statusCode != 201) {

      throw Exception(
        'Gagal menambahkan data',
      );
    }
  }
}