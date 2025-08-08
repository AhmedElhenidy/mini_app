import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_items_usecase.dart';
import '../../domain/usecases/toggle_favorite_usecase.dart';
import '../../domain/usecases/search_items_usecase.dart';
import 'items_event.dart';
import 'items_state.dart';

class ItemsBloc extends Bloc<ItemsEvent, ItemsState> {
  final GetItemsUseCase getItemsUseCase;
  final ToggleFavoriteUseCase toggleFavoriteUseCase;
  final SearchItemsUseCase searchItemsUseCase;

  ItemsBloc({
    required this.getItemsUseCase,
    required this.toggleFavoriteUseCase,
    required this.searchItemsUseCase,
  }) : super(ItemsInitial()) {
    on<LoadItems>(_onLoadItems);
    on<ToggleFavorite>(_onToggleFavorite);
    on<SearchItems>(_onSearchItems);
    on<RefreshItems>(_onRefreshItems);
  }

  Future<void> _onLoadItems(LoadItems event, Emitter<ItemsState> emit) async {
    emit(ItemsLoading());
    
    try {
      final items = await getItemsUseCase();
      final favoriteCount = items.where((item) => item.isFavorite).length;
      
      emit(ItemsLoaded(
        items: items,
        filteredItems: items,
        favoriteCount: favoriteCount,
      ));
    } catch (e) {
      emit(ItemsError('Failed to load items: ${e.toString()}'));
    }
  }

  Future<void> _onToggleFavorite(ToggleFavorite event, Emitter<ItemsState> emit) async {
    final currentState = state;
    if (currentState is ItemsLoaded) {
      try {
        final updatedItems = await toggleFavoriteUseCase(currentState.items, event.itemId);
        final favoriteCount = updatedItems.where((item) => item.isFavorite).length;
        
        // Apply current search filter
        final filteredItems = searchItemsUseCase(updatedItems, currentState.searchQuery);

        emit(currentState.copyWith(
          items: updatedItems,
          filteredItems: filteredItems,
          favoriteCount: favoriteCount,
        ));
      } catch (e) {
        emit(ItemsError('Failed to toggle favorite: ${e.toString()}'));
      }
    }
  }

  void _onSearchItems(SearchItems event, Emitter<ItemsState> emit) {
    final currentState = state;
    if (currentState is ItemsLoaded) {
      final filteredItems = searchItemsUseCase(currentState.items, event.query);
      
      emit(currentState.copyWith(
        filteredItems: filteredItems,
        searchQuery: event.query,
      ));
    }
  }

  Future<void> _onRefreshItems(RefreshItems event, Emitter<ItemsState> emit) async {
    add(LoadItems());
  }
}
