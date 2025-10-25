import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:vaave_assignment/model/post_model.dart';
import 'package:vaave_assignment/model/user_model.dart';
import 'package:vaave_assignment/model/comment_model.dart';

class ApiClient {
  final String baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<List<PostModel>> fetchPosts() async {
    try {
      final postsResponse = await http.get(
        Uri.parse('$baseUrl/posts'),
        headers: {'Accept': 'application/json'},
      );
      log("Posts response: ${postsResponse.statusCode}");

      final users = await fetchUsers();

      if (postsResponse.statusCode == 200) {
        final List<dynamic> postsJson = jsonDecode(postsResponse.body);
        final Map<int, String> userMap = {
          for (var user in users) user.id: user.username,
        };

        return postsJson.map((json) {
          final userId = json['userId'] as int;
          final username = userMap[userId] ?? 'Unknown';
          return PostModel.fromJson(json, username: username);
        }).toList();
      } else {
        throw Exception('Failed to fetch posts: ${postsResponse.statusCode}');
      }
    } catch (e) {
      log("Error fetching posts: $e");
      rethrow;
    }
  }

  Future<List<UserModel>> fetchUsers() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/users'),
        headers: {'Accept': 'application/json'},
      );
      log("Fetch users response: ${response.statusCode}");

      if (response.statusCode == 200) {
        final List<dynamic> usersJson = jsonDecode(response.body);
        return usersJson.map((json) => UserModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to fetch users: ${response.statusCode}');
      }
    } catch (e) {
      log("Error fetching users: $e");
      rethrow;
    }
  }

  Future<UserModel> fetchUser(int userId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/users/$userId'),
        headers: {'Accept': 'application/json'},
      );
      log("Fetch user $userId response: ${response.statusCode}");

      if (response.statusCode == 200) {
        final Map<String, dynamic> userJson = jsonDecode(response.body);
        return UserModel.fromJson(userJson);
      } else {
        throw Exception('Failed to fetch user: ${response.statusCode}');
      }
    } catch (e) {
      log("Error fetching user $userId: $e");
      rethrow;
    }
  }

  Future<List<CommentModel>> fetchCommentsForPost(int postId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/posts/$postId/comments'),
        headers: {'Accept': 'application/json'},
      );
      log("Fetch comments for post $postId response: ${response.statusCode}");

      if (response.statusCode == 200) {
        final List<dynamic> commentsJson = jsonDecode(response.body);
        return commentsJson.map((json) => CommentModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to fetch comments: ${response.statusCode}');
      }
    } catch (e) {
      log("Error fetching comments for post $postId: $e");
      rethrow;
    }
  }
}
