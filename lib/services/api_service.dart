import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';
import '../models/product.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<List<User>> fetchUsers() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/users'));

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => User.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load users');
      }
    } catch (e) {
      throw Exception('Error fetching users: $e');
    }
  }

  Future<User> fetchUserById(int id) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/users/$id'));

      if (response.statusCode == 200) {
        return User.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to load user');
      }
    } catch (e) {
      throw Exception('Error fetching user: $e');
    }
  }

  // Mock product service (since JSONPlaceholder doesn't have products)
  Future<List<Product>> fetchProducts() async {
    // Simulating API call with delay
    await Future.delayed(const Duration(seconds: 1));

    return [
      Product(
        id: 1,
        title: 'Product 1',
        description: 'Description for product 1',
        price: 29.99,
      ),
      Product(
        id: 2,
        title: 'Product 2',
        description: 'Description for product 2',
        price: 49.99,
      ),
      Product(
        id: 3,
        title: 'Product 3',
        description: 'Description for product 3',
        price: 19.99,
      ),
    ];
  }
}
