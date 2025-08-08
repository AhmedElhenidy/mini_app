import '../../domain/entities/item_entity.dart';

class ItemModel extends ItemEntity {
  const ItemModel({
    required super.id,
    required super.title,
    super.isFavorite = false,
    required super.timestamp,
    required super.tag,
  });

  factory ItemModel.fromJson(Map<String, dynamic> json) {
    return ItemModel(
      id: json['id'],
      title: json['title'],
      isFavorite: json['isFavorite'] ?? false,
      timestamp: DateTime.parse(json['timestamp']),
      tag: ItemTag.values.firstWhere(
        (tag) => tag.toString().split('.').last == json['tag'],
        orElse: () => ItemTag.NEW,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'isFavorite': isFavorite,
      'timestamp': timestamp.toIso8601String(),
      'tag': tag.toString().split('.').last,
    };
  }

  factory ItemModel.fromEntity(ItemEntity entity) {
    return ItemModel(
      id: entity.id,
      title: entity.title,
      isFavorite: entity.isFavorite,
      timestamp: entity.timestamp,
      tag: entity.tag,
    );
  }

  ItemEntity toEntity() {
    return ItemEntity(
      id: id,
      title: title,
      isFavorite: isFavorite,
      timestamp: timestamp,
      tag: tag,
    );
  }
}
