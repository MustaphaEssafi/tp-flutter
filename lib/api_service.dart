import 'dart:convert';
import 'package:http/http.dart' as http;

// هادي function باش تجيب البيانات
Future<List<dynamic>> fetchPosts() async {
  // URL ديال ال API
  final url = Uri.parse('https://jsonplaceholder.typicode.com/posts');

  // هاد السطر كيدير GET request
  final response = await http.get(url);

  // كنفحصو واش كلشي مزيان
  if (response.statusCode == 200) {
    // كنحول JSON ل List
    return jsonDecode(response.body);
  } else {
    throw Exception('Failed to load posts');
  }
}
