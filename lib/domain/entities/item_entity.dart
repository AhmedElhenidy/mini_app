import 'package:equatable/equatable.dart';

enum ItemTag { NEW, OLD, HOT }

class ItemEntity extends Equatable {
  final String id;
  final String title;
  final bool isFavorite;
  final DateTime timestamp;
  final ItemTag tag;

  const ItemEntity({
    required this.id,
    required this.title,
    this.isFavorite = false,
    required this.timestamp,
    required this.tag,
  });

  ItemEntity copyWith({
    String? id,
    String? title,
    bool? isFavorite,
    DateTime? timestamp,
    ItemTag? tag,
  }) {
    return ItemEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      isFavorite: isFavorite ?? this.isFavorite,
      timestamp: timestamp ?? this.timestamp,
      tag: tag ?? this.tag,
    );
  }

  String get timeSinceAdded {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }

  @override
  List<Object?> get props => [id, title, isFavorite, timestamp, tag];
}
