import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/user.dart';

typedef UserPage = ({List<User> users, bool hasMore});

class UserRepository {
  UserRepository({http.Client? client}) : _client = client ?? http.Client();

  static const _apiKey = String.fromEnvironment('REQRES_API_KEY');
  static const perPage = 10;

  final http.Client _client;

  Future<UserPage> fetchUsers(int page) async {
    final response = await _client
        .get(
          Uri.https('reqres.in', '/api/users', {
            'page': '$page',
            'per_page': '$perPage',
          }),
          headers: {'x-api-key': _apiKey},
        )
        .timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) {
      throw http.ClientException('HTTP ${response.statusCode}');
    }
    final body = jsonDecode(response.body) as Map<String, dynamic>;
    return (
      users: [
        for (final user in body['data'] as List)
          User.fromJson(user as Map<String, dynamic>),
      ],
      hasMore: page < (body['total_pages'] as int),
    );
  }
}
