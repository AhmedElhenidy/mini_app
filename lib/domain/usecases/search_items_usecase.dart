import '../entities/item_entity.dart';

class SearchItemsUseCase {
  List<ItemEntity> call(List<ItemEntity> items, String query) {
    if (query.isEmpty) {
      return items;
    }
    
    return items.where((item) {
      return item.title.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }
}
