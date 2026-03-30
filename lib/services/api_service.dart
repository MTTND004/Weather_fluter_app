import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post_model.dart';

class ApiService {

  static const String baseUrl =
      "https://dummyjson.com/posts";

  // GET
  static Future<List<Post>> getPosts() async {

    final response =
    await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {

      final Map<String, dynamic> data =
      json.decode(response.body);

      final List list =
      data['posts'];

      return list
          .map((e) =>
          Post.fromJson(e))
          .toList();

    } else {
      throw Exception("GET failed");
    }
  }

  // POST
  static Future<void> createPost({
    required String title,
    required String body, required int userId,
  }) async {

    final response =
    await http.post(
      Uri.parse(baseUrl),
      headers: {
        "Content-Type":
        "application/json",
      },
      body: json.encode({
        "title": title,
        "body": body,
        "userId": 1,
      }),
    );

    print("POST: ${response.statusCode}");

    if (response.statusCode != 200 &&
        response.statusCode != 201) {
      throw Exception("POST failed");
    }
  }

  // PUT
  static Future<void> updatePost({
    required int id,
    required String title,
    required String body,
  }) async {

    final response =
    await http.put(
      Uri.parse("$baseUrl/$id"),
      headers: {
        "Content-Type":
        "application/json",
      },
      body: json.encode({

        "title": title,
        "body": body,
        "userId": 1,
      }),
    );

    print("PUT: ${response.statusCode}");

    if (response.statusCode != 200) {
      throw Exception("PUT failed");
    }
  }

  // DELETE
  static Future<void> deletePost(
      int id) async {

    final response =
    await http.delete(
      Uri.parse("$baseUrl/$id"),
    );

    if (response.statusCode != 200) {
      throw Exception("DELETE failed");
    }
  }
}