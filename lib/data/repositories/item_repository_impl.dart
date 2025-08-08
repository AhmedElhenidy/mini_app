import '../../domain/entities/item_entity.dart';
import '../../domain/repositories/item_repository.dart';
import '../datasources/item_local_datasource.dart';
import '../datasources/item_remote_datasource.dart';

class ItemRepositoryImpl implements ItemRepository {
  final ItemRemoteDataSource remoteDataSource;
  final ItemLocalDataSource localDataSource;

  ItemRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<List<ItemEntity>> getItems() async {
    final itemModels = await remoteDataSource.getItems();
    return itemModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<Set<String>> getFavoriteIds() async {
    return await localDataSource.getFavoriteIds();
  }

  @override
  Future<bool> saveFavoriteIds(Set<String> favoriteIds) async {
    return await localDataSource.saveFavoriteIds(favoriteIds);
  }

  @override
  Future<bool> addFavorite(String itemId) async {
    return await localDataSource.addFavorite(itemId);
  }

  @override
  Future<bool> removeFavorite(String itemId) async {
    return await localDataSource.removeFavorite(itemId);
  }

  @override
  Future<bool> clearAllFavorites() async {
    return await localDataSource.clearAllFavorites();
  }
}
