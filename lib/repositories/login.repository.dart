import 'dart:convert';
import 'package:assistant/models/login.model.dart';
import 'package:assistant/models/user.model.dart';
import 'package:assistant/tools/address.dart';
import 'package:http/http.dart' as http;

//c'est dans le dossier repositoryu on cree les connexion avec le Backend, on y met les connexion htpp avec les erreur etc

class LoginRepository{
  Future <Map<String, dynamic>>login(String phone_number, int code_pin) async{
    var url="$address/login";
    Map<String, String> headers = {
      "Content-Type": "application/json",
      "Accept": "application/json",
    };
    var identifiants={
      "phone_number": phone_number,
      "code_pin": code_pin,
    };

    try {
        http.Response response=await http.post(Uri.parse(url), headers: headers, body: json.encode(identifiants));
        print("response= ${response}");
        if(response.statusCode==200){
          Map<String, dynamic> result= jsonDecode(response.body);
          print("response= ${result}");
          Login reponseToken=Login(accessToken: result["token"], message: "Inscrptions reussit");
          User reponseUser = User.fromJson(result["user"]);

          Map<String, dynamic> finalReponse = {
            "responseToken": reponseToken,
            "user": reponseUser,
          };

          return finalReponse;
        }
        else{
          Map<String, dynamic> result= jsonDecode(response.body);
          return throw('${result["error"]}');
        }
    }catch(err){
      print("err= ${err}");
      return throw('${err.toString()}');
    }

  }
}