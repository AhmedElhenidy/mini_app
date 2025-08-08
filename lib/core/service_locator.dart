import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Data Sources
import '../data/datasources/item_local_datasource.dart';
import '../data/datasources/item_remote_datasource.dart';

// Repositories
import '../data/repositories/item_repository_impl.dart';
import '../domain/repositories/item_repository.dart';

// Use Cases
import '../domain/usecases/get_items_usecase.dart';
import '../domain/usecases/toggle_favorite_usecase.dart';
import '../domain/usecases/search_items_usecase.dart';

// Presentation
import '../presentation/bloc/items_bloc.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  //! External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);

  //! Data sources
  sl.registerLazySingleton<ItemRemoteDataSource>(
    () => ItemRemoteDataSourceImpl(),
  );

  sl.registerLazySingleton<ItemLocalDataSource>(
    () => ItemLocalDataSourceImpl(sharedPreferences: sl()),
  );

  //! Repository
  sl.registerLazySingleton<ItemRepository>(
    () => ItemRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );

  //! Use cases
  sl.registerLazySingleton(() => GetItemsUseCase(sl()));
  sl.registerLazySingleton(() => ToggleFavoriteUseCase(sl()));
  sl.registerLazySingleton(() => SearchItemsUseCase());

  //! BLoC
  sl.registerFactory(
    () => ItemsBloc(
      getItemsUseCase: sl(),
      toggleFavoriteUseCase: sl(),
      searchItemsUseCase: sl(),
    ),
  );
}
