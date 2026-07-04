import 'dart:async';
import 'dart:core';
import 'dart:io';

import 'package:path/path.dart';
import 'package:http/http.dart' as http;

class Api {
  static final _api = Api._internal();

  factory Api() {
    return _api;
  }
  Api._internal();
  String? accessToken;
  String? token;
  String? baseUrl = "livestock.gob.pk:9446";

  Future<http.Response> httpGet({required endPath, required path}) {
    print("https://${baseUrl}/${path}/$endPath");
    print("token::: $token");

    print("PArsing Url");

    var uri = Uri.https("$baseUrl", "/$path/$endPath");
    print(uri);
    return http.get(uri, headers: {
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
    });
  }

  Future<http.Response> httpTenantLogin(String path, Object body) {
    final uri = Uri.parse("https://$path");

    var headers = {
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
    };
    return http.post(uri, body: body, headers: headers);
  }

  Future<http.Response> httpPost({endPath, body, path, bool cType = false}) {
    final uri = Uri.parse("https://$baseUrl/$path/$endPath");
    // print(uri);

    var headers = {
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
    };
    if (cType) {
      headers = {
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
        'Content-type': 'application/json',
      };
    }
    return http.post(uri, body: body, headers: headers);
  }

  Future<http.Response> httpPostWithFile(
      String endPath, Map<String, String> body,
      {file, String path = 'api'}) async {
    Map<String, String> headers = {
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
    };
    var uri = Uri.parse("https://${this.baseUrl}/$path/$endPath");
    http.MultipartRequest request = http.MultipartRequest('POST', uri);
    request.headers.addAll(headers);
    request.fields.addAll(body);
    if (file == null) {
    } else {
      var length = await file.length();
      request.files.add(
        http.MultipartFile('image', file.openRead(), length,
            filename: basename(file.path)),
      );
    }
    return await http.Response.fromStream(await request.send());
  }

  Future<http.Response> httpPutWithFile(
      String endPath, Map<String, String> body,
      {required File file, String path = 'app'}) async {
    Map<String, String> headers = {
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
    };
    // print('check');
    var uri = Uri.parse("http://${this.baseUrl}/${path}/$endPath");
    http.MultipartRequest request = new http.MultipartRequest('PUT', uri);
    request.headers.addAll(headers);
    request.fields.addAll(body);
    if (file == null) {
    } else {
      var length = await file.length();
      request.files.add(
        http.MultipartFile('image', file.openRead(), length,
            filename: basename(file.path)),
      );
    }
    return await http.Response.fromStream(await request.send());
  }

  Future<http.Response> httpPostLogin({endPath, path, body}) {
    final uri = Uri.parse("http://$baseUrl/${path}/$endPath");
    // print(uri);

    // var headers = {
    //   'Authorization': 'Bearer $token',
    //   'Accept': 'application/json',
    // };
    // if (cType) {
    //   headers = {
    //     'Authorization': 'Bearer $token',
    //     'Accept': 'application/json',
    //     'Content-type': 'application/json',
    //   };
    // }
    return http.post(uri, body: body);
  }
}
