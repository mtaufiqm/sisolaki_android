import 'dart:convert';
import 'package:http/http.dart' as ht;
import 'package:sisolaki/helper/local_storage.dart';

class InitRequest{
  static String baseUrl = "https://sisolaki.bpsluwu.id";
  static ht.Client httpClient = ht.Client();
  static Future<ht.Response> get(String path) async {
    String bearerHeader = (await LocalStorage.getStorage().read(key:"jwt"))??"";
    return await InitRequest.httpClient.get(Uri.parse(baseUrl+""+path),headers: {
      "Authorization":"Bearer $bearerHeader"
    });
  }

  static Future<ht.Response> post(String path,Object? body) async {
    String bearerHeader = (await LocalStorage.getStorage().read(key:"jwt"))??"";
    print("JSON ENCODE ${jsonEncode(body)}");
    return await InitRequest.httpClient.post(Uri.parse(baseUrl+""+path),headers: {
      "Authorization":"Bearer $bearerHeader","Content-Type":"application/json"
    },body: jsonEncode(body));
  }

  static Future<ht.Response> put(String path,Object? body) async {
    String bearerHeader = (await LocalStorage.getStorage().read(key:"jwt"))??"";
    print("JSON ENCODE ${jsonEncode(body)}");
    return await InitRequest.httpClient.put(Uri.parse(baseUrl+""+path),headers: {
      "Authorization":"Bearer $bearerHeader","Content-Type":"application/json"
    },body: jsonEncode(body));
  }

  static Future<ht.Response> postFile(String path,List<int> bytes,String fileName) async {
    String bearerHeader = (await LocalStorage.getStorage().read(key:"jwt"))??"";
    var multiPart = ht.MultipartRequest("POST",Uri.parse("${baseUrl}${path}"));
    var partFiles = ht.MultipartFile.fromBytes("files", bytes,filename: fileName);
    multiPart.files.add(partFiles);
    multiPart.headers["Authorization"] = "Bearer ${bearerHeader}";
    var streamResponse = await multiPart.send();
    var response = await ht.Response.fromStream(streamResponse);
    return response;
  }

  static Future<ht.Response> delete(String path) async {
    String bearerHeader = (await LocalStorage.getStorage().read(key:"jwt"))??"";
    return await InitRequest.httpClient.delete(Uri.parse(baseUrl+""+path),headers: {
      "Authorization":"Bearer ${bearerHeader}"
    });
  }

  static void handleError(ht.Response response){
    if(response.statusCode >= 500){
      throw Exception("Error Internal Server");
    }
    if(response.statusCode >= 400){
      try{
        var decodedJson = jsonDecode(response.body);
        var errorMessage = decodedJson["message"] == null? null : decodedJson["message"];
        throw Exception(errorMessage);
      } catch(e){
        print(e);
        throw Exception("Error Request");
      }
    }
  }
}