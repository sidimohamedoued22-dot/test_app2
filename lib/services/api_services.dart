import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiServices {

  static dynamic getData(String url) async {
    try{
      var response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        var value = jsonDecode(response.body);  // json.decode() convertit une chaîne JSON en un objet Dart (Map ou List)
        return value;
      } else {
        throw("Code : ${response.statusCode} Raison : ${response.reasonPhrase}");
      }
    } catch(e, stacktrace) {
      print("$e $stacktrace");
      
    }
  }
}