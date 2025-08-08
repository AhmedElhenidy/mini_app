import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

abstract class ItemLocalDataSource {
  Future<Set<String>> getFavoriteIds();
  Future<bool> saveFavoriteIds(Set<String> favoriteIds);
  Future<bool> addFavorite(String itemId);
  Future<bool> removeFavorite(String itemId);
  Future<bool> clearAllFavorites();
}

class ItemLocalDataSourceImpl implements ItemLocalDataSource {
  final SharedPreferences sharedPreferences;
  static const String _favoritesKey = 'favorite_items';

  ItemLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<Set<String>> getFavoriteIds() async {
    try {
      final favoritesJson = sharedPreferences.getString(_favoritesKey);
      
      if (favoritesJson != null) {
        final List<dynamic> favoritesList = json.decode(favoritesJson);
        return favoritesList.cast<String>().toSet();
      }
      
      return <String>{};
    } catch (e) {
      // Return empty set if there's an error
      return <String>{};
    }
  }

  @override
  Future<bool> saveFavoriteIds(Set<String> favoriteIds) async {
    try {
      final favoritesJson = json.encode(favoriteIds.toList());
      return await sharedPreferences.setString(_favoritesKey, favoritesJson);
    } catch (e) {
      return false;
    }
  }

  @override
  Future<bool> addFavorite(String itemId) async {
    try {
      final currentFavorites = await getFavoriteIds();
      currentFavorites.add(itemId);
      return await saveFavoriteIds(currentFavorites);
    } catch (e) {
      return false;
    }
  }

  @override
  Future<bool> removeFavorite(String itemId) async {
    try {
      final currentFavorites = await getFavoriteIds();
      currentFavorites.remove(itemId);
      return await saveFavoriteIds(currentFavorites);
    } catch (e) {
      return false;
    }
  }

  @override
  Future<bool> clearAllFavorites() async {
    try {
      return await sharedPreferences.remove(_favoritesKey);
    } catch (e) {
      return false;
    }
  }
}
