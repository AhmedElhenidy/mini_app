import '../entities/item_entity.dart';

abstract class ItemRepository {
  Future<List<ItemEntity>> getItems();
  Future<Set<String>> getFavoriteIds();
  Future<bool> saveFavoriteIds(Set<String> favoriteIds);
  Future<bool> addFavorite(String itemId);
  Future<bool> removeFavorite(String itemId);
  Future<bool> clearAllFavorites();
}
