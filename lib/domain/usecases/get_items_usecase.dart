import '../entities/item_entity.dart';
import '../repositories/item_repository.dart';

class GetItemsUseCase {
  final ItemRepository repository;

  GetItemsUseCase(this.repository);

  Future<List<ItemEntity>> call() async {
    final items = await repository.getItems();
    final favoriteIds = await repository.getFavoriteIds();
    
    return items.map((item) {
      return item.copyWith(isFavorite: favoriteIds.contains(item.id));
    }).toList();
  }
}
