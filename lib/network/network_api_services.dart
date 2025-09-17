import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:reachmyindia_repo/utils/widget_utils.dart';

import '../exceptions/exceptions.dart';
import 'base_api_services.dart';

class NetworkApiServices implements BaseApiServices {
  final String basicAuth =
      'Basic ${base64Encode(utf8.encode('CMSRMIMOBUSER:8u9d@>HD6c5z]f'))}';

  @override
  Future getApi({required String? url}) async {
    try {
      dynamic responseJson;
      var response =
          await http.get(Uri.parse(url!)).timeout(const Duration(seconds: 45));
      responseJson = returnResponse(response);
      if (kDebugMode) {
        print('ApiUrl : $url');
        print("****************** Status code *************");
        print(response.statusCode);
        // print("****************** Response from server *************");
        // print("");
        // print(responseJson);
      }
      return responseJson;
    } on SocketException {
      throw NoInternetException();
    } on TimeoutException {
      throw RequestTimeOutException();
    } on FetchDataException {
      throw FetchDataException();
    } on UnAuthorisedException {
      throw UnAuthorisedException();
    }
  }

  @override
  Future postApi({required String? url, required body}) async {
    try {
      if (kDebugMode) {
        print(DateTime.now());
        print('ApiUrl : $url');
        print("****************** Api body *************");
        print(json.encode(body));
      }
      var response =
          await http.post(Uri.parse(url!), body: json.encode(body), headers: {
        'Content-Type': 'application/json',
        'Authorization': basicAuth,
      }).timeout(const Duration(seconds: 120));

      dynamic responseJson = returnResponse(response);
      if (kDebugMode) {
        print(response.statusCode);
        print("****************** Response from server *************");
        print(responseJson);
      }
      return responseJson;
    } on SocketException {
      if (kDebugMode) {
        print("*******************");
        print(NoInternetException());
      }
      WidgetUtils.showNoInternetPopUp();
    } on TimeoutException {
      if (kDebugMode) {
        print("*******************");
        print(RequestTimeOutException());
      }
      throw RequestTimeOutException();
    } on FetchDataException {
      if (kDebugMode) {
        print("*******************");
        print(FetchDataException()); }
      throw FetchDataException();
    } on UnAuthorisedException {
      if (kDebugMode) {
        print("*******************");
        print(UnAuthorisedException());
      }
      throw UnAuthorisedException();
    }
  }

  @override
  Future<dynamic> postMultipartApi({
    required String? url,
    required File file,
    Map<String, String>? fields,
  }) async {
    try {

      if (kDebugMode) {
        print(DateTime.now());
        print('ApiUrl : $url');
        print('file : $file');
        print("****************** Api body *************");
        print(json.encode(fields));
      }
      var uri = Uri.parse(url!);
      var request = http.MultipartRequest('POST', uri);
      request.headers.addAll({
        'Content-Type': 'application/json',
        'Authorization': basicAuth,
      });

      String filename = file.path.split('/').last;
      request.files.add(await http.MultipartFile.fromPath(
        'UploadedFile',
        file.path,
        filename: filename,
      ));

      if (fields != null) {
        request.fields.addAll(fields);
      }
      var response = await request.send();

      var responseString = await response.stream.bytesToString();
      var response1 = http.Response(responseString, response.statusCode);
      dynamic responseJson = returnResponse(response1);
      if (kDebugMode) {
        print(response1.statusCode);
        print("****************** Response from server *************");
        print(responseJson);
      }
      return responseJson;
    } on SocketException {
      if (kDebugMode) {
        print("*******************");
        print(NoInternetException());
      }
      throw NoInternetException();
    } on TimeoutException {
      if (kDebugMode) {
        print("*******************");
        print(RequestTimeOutException());
      }
      throw RequestTimeOutException();
    } on FetchDataException {
      if (kDebugMode) {
        print("*******************");
        print(FetchDataException());
      }
      throw FetchDataException();
    } on UnAuthorisedException {
      if (kDebugMode) {
        print("*******************");
        print(UnAuthorisedException());
      }
      throw UnAuthorisedException();
    }
  }

  ///handle status code
  dynamic returnResponse(http.Response response) {
    print(response.statusCode);
    switch (response.statusCode) {
      case 200:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 401:
        throw UnAuthorisedException();
      case 500:
        throw FetchDataException();
      default:
        throw UnAuthorisedException();
    }
  }
}
