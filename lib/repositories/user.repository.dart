import 'dart:convert';
import 'package:assistant/models/user.model.dart';
import 'package:assistant/tools/address.dart';
import 'package:http/http.dart' as http;

class UserRepository {
  
  Future<User> getUserResponse(String token) async {
  final url = Uri.parse("$address/user/info");
  final headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'Authorization': 'Bearer $token',
  };

  print("📤 [getInfoResponse]");
  print("URL: $url");
  print("Headers: $headers");

  final response = await http.get(url, headers: headers);

  print("✅ Status code: ${response.statusCode}");
  print("📥 Response body: ${response.body}");

  if (response.statusCode == 200) {
    return User.fromJson(jsonDecode(response.body));
  } else {
    throw Exception(
        '❌ Erreur lors de la récupération des infos de lutilisateur: ${response.statusCode} - ${response.body}');
  }
}

}
