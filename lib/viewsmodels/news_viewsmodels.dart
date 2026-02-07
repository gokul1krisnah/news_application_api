import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:news_application/models/news_models.dart';
import 'package:http/http.dart' as http;

class NewsProvider extends ChangeNotifier {
  bool isLoading = false;

  List<NewsModels> news = [];

  final String apiKey = '6817daadd67943a882ba7f963ecb4fef';

  Future<void> fetchNews() async {
    try {
      isLoading = true;
      Future.delayed(Duration(seconds: 2));
      notifyListeners();

      final url = Uri.parse(
        "https://newsapi.org/v2/top-headlines?sources=bbc-news&apiKey=$apiKey"

      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        List list = data['articles'];

        news = list.map((json) => NewsModels.fromJson(json)).toList();
      } else {
        print("Failed");
      }
    } catch (e) {
      print("Error Occured : ${e}");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
