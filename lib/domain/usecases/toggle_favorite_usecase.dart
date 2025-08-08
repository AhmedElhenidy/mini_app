import '../entities/item_entity.dart';
import '../repositories/item_repository.dart';

class ToggleFavoriteUseCase {
  final ItemRepository repository;

  ToggleFavoriteUseCase(this.repository);

  Future<List<ItemEntity>> call(List<ItemEntity> items, String itemId) async {
    final updatedItems = items.map((item) {
      if (item.id == itemId) {
        return item.copyWith(isFavorite: !item.isFavorite);
      }
      return item;
    }).toList();

    final item = updatedItems.firstWhere((item) => item.id == itemId);
    if (item.isFavorite) {
      await repository.addFavorite(itemId);
    } else {
      await repository.removeFavorite(itemId);
    }

    return updatedItems;
  }
}
