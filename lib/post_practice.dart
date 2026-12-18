import 'dart:convert';
import 'package:http/http.dart' as http;

/*
import dart.convert and http package
async
url
json to dart map conversion
await http.post
print status
print body
print name and email
*/
void main() async{
final url = Uri.parse('https://jsonplaceholder.typicode.com/users');

final Map<String, dynamic> body = {
  'name' : 'Chetan',
  'email' : 'chetan@gmail.com',
  'age' : 24
};

final response = await http.post(
  url,
  headers: {'Content-Type': 'application/json'},
  body : jsonEncode(body),
);
print('Status: ${response.statusCode}');

if (response.statusCode == 201){
  final Map<String, dynamic> data = jsonDecode(response.body);
  print('Created user with id: ${data['id']}');
     print('Name: ${data['name']}');
     print('age: ${data['age']}');
  } else {
    print('Request failed: ${response.statusCode}');
  }
}
