import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/article.dart';
import '../services/api_service.dart';

class ArticleViewModel extends ChangeNotifier {
  List<Article> articles = [];
  List<Article> favorites = [];
  bool isLoading = false;

  final ApiService apiService = ApiService();

  Future<void> fetchArticles() async {
    try {
      isLoading = true;
      notifyListeners();

      articles = await apiService.fetchArticles();
      await loadFavorites();

      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  // ===== STORAGE =====
  Future<void> saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> data =
    favorites.map((e) => jsonEncode(e.toJson())).toList();

    await prefs.setStringList('favorites', data);
  }

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? data = prefs.getStringList('favorites');

    if (data != null) {
      favorites = data.map((e) {
        return Article.fromJson(jsonDecode(e));
      }).toList();
    }
  }

  // 🔥 FIX KHÔNG DÙNG contains()
  void toggleFavorite(Article article) {
    if (favorites.any((e) => e.id == article.id)) {
      favorites.removeWhere((e) => e.id == article.id);
    } else {
      favorites.add(article);
    }

    saveFavorites();
    notifyListeners();
  }

  bool isFavorite(Article article) {
    return favorites.any((e) => e.id == article.id);
  }
}