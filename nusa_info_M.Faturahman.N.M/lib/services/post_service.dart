import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../models/post.dart';

class PostService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';
  static const Duration _timeout = Duration(seconds: 10);

  /// GET /posts
  Future<List<Post>> fetchPosts() async {
    try {
      // 1. Buat alamat
      final uri = Uri.parse('$_baseUrl/posts');
      // 2. Kirim request
      final response = await http.get(uri).timeout(_timeout);
      // 3. Cek status code
      if (response.statusCode == 200) {
        // 4. Ubah JSON menjadi objek
        final List<dynamic> data = jsonDecode(response.body);
        return data
            .map((e) => Post.fromJson(e as Map<String, dynamic>))
            .toList();
      }
      throw Exception('Gagal memuat pengumuman (kode ${response.statusCode})');
    } on SocketException {
      throw Exception('Tidak ada koneksi internet. Periksa jaringan Anda.');
    } on TimeoutException {
      throw Exception('Koneksi terlalu lama. Coba lagi.');
    }
  }

  /// GET /posts/{id}/comments
  Future<List<Comment>> fetchComments(int postId) async {
    try {
      final uri = Uri.parse('$_baseUrl/posts/$postId/comments');
      final response = await http.get(uri).timeout(_timeout);
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data
            .map((e) => Comment.fromJson(e as Map<String, dynamic>))
            .toList();
      }
      throw Exception('Gagal memuat komentar (kode ${response.statusCode})');
    } on SocketException {
      throw Exception('Tidak ada koneksi internet. Periksa jaringan Anda.');
    } on TimeoutException {
      throw Exception('Koneksi terlalu lama. Coba lagi.');
    }
  }

  /// POST /posts
  Future<Post> createPost(Post post) async {
    try {
      final uri = Uri.parse('$_baseUrl/posts');
      final response = await http
          .post(
            uri,
            headers: {'Content-Type': 'application/json; charset=UTF-8'},
            body: jsonEncode(post.toJson()),
          )
          .timeout(_timeout);
      if (response.statusCode == 201) {
        return Post.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
      }
      throw Exception('Gagal membuat pengumuman (kode ${response.statusCode})');
    } on SocketException {
      throw Exception('Tidak ada koneksi internet. Periksa jaringan Anda.');
    } on TimeoutException {
      throw Exception('Koneksi terlalu lama. Coba lagi.');
    }
  }
}
