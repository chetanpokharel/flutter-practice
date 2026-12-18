/*
-this code connects to an API.
-sends http GET requests to fetch user information.
-receives a response from the server.
convert JSON response into dart map
-print user's name and email.
*/


/*
import dart.convert and http package
async
url
await
print status
print body
json to dart map conversion
print name and email
*/

import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async{
final url = Uri.parse('https://jsonplaceholder.typicode.com/users/999');
final response = await http.get(url);
print('Status: ${response.statusCode}');
print('Body: ${response.body}');

if (response.statusCode == 200){
final Map<String, dynamic> data = jsonDecode(response.body);
print('Name: ${data['name']}');
print('Email: ${data['email']}');
}else{
  print('Request Failed: ${response.statusCode}');
}
}