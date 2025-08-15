import 'dart:convert';
import 'package:assistant/models/chatresponse.model.dart';
import 'package:assistant/models/historique.model.dart';
import 'package:assistant/tools/address.dart';
import 'package:http/http.dart' as http;

class ChatRepository {
  // ✅ ENVOI DU PREMIER MESSAGE
  Future<ChatResponse> sendInitialMessage(String message, String sessionId, String token) async {
    final url = Uri.parse("$address/chatbot");
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    };
    final body = jsonEncode({
      'message': message,
      'session_id': sessionId,
    });

    print("📤 [sendInitialMessage]");
    print("URL: $url");
    print("Headers: $headers");
    print("Body: $body");

    final response = await http.post(url, headers: headers, body: body);

    print("✅ Status code: ${response.statusCode}");
    print("📥 Response body: ${response.body}");

    if (response.statusCode == 200) {
      return ChatResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('❌ Erreur lors de l\'envoi du message: ${response.statusCode} - ${response.body}');
    }
  }

  // ✅ ENVOI D'UNE RÉPONSE UTILISATEUR
  Future<ChatResponse> sendUserResponse(Map<String, dynamic> responseData, String sessionId, String token) async {
    final url = Uri.parse("$address/chatbot");
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };

    // 🛠️ NE PAS envoyer 'message' ici (sinon Laravel déclenche une erreur de validation)
    final bodyMap = {
      ...responseData,
      'is_response': true,
      'session_id': sessionId,
    };

    final body = jsonEncode(bodyMap);

    print("📤 [sendUserResponse]");
    print("URL: $url");
    print("Headers: $headers");
    print("Body: $body");

    final response = await http.post(url, headers: headers, body: body);

    print("✅ Status code: ${response.statusCode}");
    print("📥 Response body: ${response.body}");

    if (response.statusCode == 200) {
      return ChatResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('❌ Erreur lors de la réponse utilisateur: ${response.statusCode} - ${response.body}');
    }
  }

  Future<HistoriqueResponse> getInfoResponse(String token) async {
  final url = Uri.parse("$address/user/historique");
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
    return HistoriqueResponse.fromJson(jsonDecode(response.body));
  } else {
    throw Exception(
        '❌ Erreur lors de la récupération des infos: ${response.statusCode} - ${response.body}');
  }
}

}
