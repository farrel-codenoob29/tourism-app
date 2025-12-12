import 'dart:convert';

import 'package:tourism_app/data/models/tourism_detail_response.dart';
import 'package:tourism_app/data/models/tourism_list_response.dart';
import 'package:http/http.dart' as http;


class ApiService {
  static const String _baseUrl = "https://tourism-api.dicoding.dev";

  // todo-02-api-05: create an end-point to get a list of tourism
  Future<TourismListResponse> getTourismList() async {
    final response = await http.get(Uri.parse("$_baseUrl/list"));

    if (response.statusCode == 200) {
      return TourismListResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load tourism list');
    }
  }

  Future<TourismDetailResponse> getTourismDetail(int id) async {
    final response = await http.get(Uri.parse("$_baseUrl/detail/$id"));

    if (response.statusCode == 200) {
      return TourismDetailResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load tourism detail');
    }
  }
}