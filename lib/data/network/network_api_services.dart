import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:getxmvvm/data/app_exceptions.dart';
import 'package:getxmvvm/data/network/base_api_services.dart';
import 'package:http/http.dart' as http;

class NetworkApiServices extends BaseApiServices {
  /// GET API
  @override
  Future<dynamic> getApi(String url) async {
    dynamic responseJson;
    if (kDebugMode) {
      print(url);
    }
    try {
      final response = await http
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 30));
      responseJson = returnResponse(response);
    } on SocketException {
      throw InternetException("");
    } on RequestTimeOutException {
      throw RequestTimeOutException("");
    }
  }

  /// POST API
  @override
  Future<dynamic> postApi(var data, String url) async {
    dynamic responseJson;
    if (kDebugMode) {
      print("$url \n $data");
    }
    try {
      final response = await http
          .post(Uri.parse(url), body: jsonEncode(data))
          .timeout(const Duration(seconds: 30));
      responseJson = returnResponse(response);
    } on SocketException {
      throw InternetException("");
    } on RequestTimeOutException {
      throw RequestTimeOutException("");
    }
  }

  /// RETURN RESPONSE METHOD
  dynamic returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 400:
        throw InvalidUrlException("");
      default:
        throw FetchDataException(
          "Error occurred while communicating with server ${response.statusCode.toString()}",
        );
    }
  }
}
