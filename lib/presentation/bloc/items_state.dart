import 'package:equatable/equatable.dart';
import '../../domain/entities/item_entity.dart';

abstract class ItemsState extends Equatable {
  const ItemsState();

  @override
  List<Object> get props => [];
}

class ItemsInitial extends ItemsState {}

class ItemsLoading extends ItemsState {}

class ItemsLoaded extends ItemsState {
  final List<ItemEntity> items;
  final List<ItemEntity> filteredItems;
  final String searchQuery;
  final int favoriteCount;

  const ItemsLoaded({
    required this.items,
    required this.filteredItems,
    this.searchQuery = '',
    required this.favoriteCount,
  });

  ItemsLoaded copyWith({
    List<ItemEntity>? items,
    List<ItemEntity>? filteredItems,
    String? searchQuery,
    int? favoriteCount,
  }) {
    return ItemsLoaded(
      items: items ?? this.items,
      filteredItems: filteredItems ?? this.filteredItems,
      searchQuery: searchQuery ?? this.searchQuery,
      favoriteCount: favoriteCount ?? this.favoriteCount,
    );
  }

  @override
  List<Object> get props => [items, filteredItems, searchQuery, favoriteCount];
}

class ItemsError extends ItemsState {
  final String message;

  const ItemsError(this.message);

  @override
  List<Object> get props => [message];
}
