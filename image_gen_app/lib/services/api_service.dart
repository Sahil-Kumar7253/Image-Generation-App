import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService{
  static const String _baseURl = "http://10.0.2.2:3000/api/img/generate";

  static Future<String> generateImage(String prompt) async{
    try{
      final response = await http.post(
        Uri.parse(_baseURl),
        headers: {
          "Content-Type": "application/json"
        },
        body: jsonEncode({"prompt": prompt})
      );

      if(response.statusCode == 200){
        final data = jsonDecode(response.body);
        return data["imageBase64"];
      }else{
        final errorData = jsonDecode(response.body);
        throw Exception("Failed to generate image : ${errorData['error']}");
      }
    }catch(e){
      print(e);
      throw Exception("Could not Connect To The server");
    }
  }

}