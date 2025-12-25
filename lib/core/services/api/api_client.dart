import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:note_craft/core/utils/typedefs.dart';

class ApiClient {
  ApiClient({required this.baseUrl}) {
    _mainHeaders = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
  }

  final String baseUrl;
  late Mss _mainHeaders;

  Future<Mss> _getHeaders(Mss? headers) async {
    return {..._mainHeaders, if (headers != null) ...headers};
  }

  Future<http.Response> getData(String url, {Mss? headers}) async {
    final fullUrl = Uri.parse('$baseUrl$url');
    debugPrint('fullUrl: $fullUrl');

    try {
      final response = await http.get(
        fullUrl,
        headers: await _getHeaders(headers),
      );
      return response;
    } catch (ex) {
      debugPrint('request error: $ex');
      return http.Response(jsonEncode({'error': ex.toString()}), 500);
    }
  }

  Future<http.Response> getDataforTranslate(String url, {Mss? headers}) async {
    final fullUrl = Uri.parse(url);
    debugPrint('fullUrl: $fullUrl');

    try {
      final response = await http.get(
        fullUrl,
        headers: await _getHeaders(headers),
      );
      return response;
    } catch (ex) {
      debugPrint('request error: $ex');
      return http.Response(jsonEncode({'error': ex.toString()}), 500);
    }
  }

  Future<http.Response> postData(
    String url,
    dynamic body, {
    String? token,
  }) async {
    final fullUrl = Uri.parse('$baseUrl$url');
    debugPrint('fullUrl: $fullUrl');
    debugPrint('body: $body');
    try {
      final response = await http.post(
        fullUrl,
        headers: await _getHeaders({
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        }),
        body: jsonEncode(body),
      );

      return response;
    } catch (ex) {
      debugPrint('error: $ex');
      return http.Response(jsonEncode({'error': ex.toString()}), 500);
    }
  }
}
