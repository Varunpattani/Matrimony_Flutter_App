import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiDemo{
  String baseUrl = 'https://67c84db50acf98d07085edaa.mockapi.io/matri/';

  Future<dynamic> getUsers(context) async {
    http.Response res = await http.get(Uri.parse(baseUrl + 'users'));
    return convertJSONToData(res);
  }

  Future<dynamic> addUser({context, map}) async {
    http.Response res = await http.post(
      Uri.parse(baseUrl + 'users'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(map),
    );

    print("******** ########## ${res.body}");
    print(res.statusCode);


    return convertJSONToData(res);
  }

  Future<dynamic> updateUser({id, map, context}) async {
    http.Response res = await http.put(
      Uri.parse(baseUrl + 'users/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(map),
    );
    return convertJSONToData(res);
  }

  Future<dynamic> deleteUser({id, context}) async {
    http.Response res = await http.delete(Uri.parse(baseUrl + 'users/$id'));
    return convertJSONToData(res);
  }

  dynamic convertJSONToData(http.Response res) {
    if (res.statusCode >= 200 && res.statusCode < 300) {
      try {
        return jsonDecode(res.body);
      } catch (e) {
        print('JSON Decode Error: $e, body: ${res.body}');
        return res.body;
      }
    } else if (res.statusCode == 404) {
      return 'PAGE NOT FOUND PLEAE CHECK YOUR URL';
    } else if (res.statusCode == 500) {
      return 'SERVER ERROR';
    } else {
      print('API Error: StatusCode: ${res.statusCode}, Body: ${res.body}');
      return 'Error: ${res.statusCode}';
    }
  }
}