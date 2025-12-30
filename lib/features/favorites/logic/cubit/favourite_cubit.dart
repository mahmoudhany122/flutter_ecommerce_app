import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../home/data/ models/product_model.dart';
import '../../data/repositories/favorites_repo.dart';
import 'favourite_state.dart';


class FavoritesCubit extends Cubit<FavoritesState> {
  final FavoritesRepository favoritesRepository;

  FavoritesCubit({required this.favoritesRepository}) : super(FavoritesInitial());

  // ═══════════════════════════════════════════
  // 📥 Load Favorites
  // ═══════════════════════════════════════════
  Future<void> loadFavorites() async {
    emit(FavoritesLoading());

    try {
      final favorites = await favoritesRepository.getFavorites();
      final count = await favoritesRepository.getFavoritesCount();

      emit(FavoritesLoaded(
        favorites: favorites,
        count: count,
      ));
    } catch (e) {
      emit(FavoritesError(message: e.toString()));
    }
  }

  // ═══════════════════════════════════════════
  // ➕ Add to Favorites
  // ═══════════════════════════════════════════
  Future<void> addToFavorites(ProductModel product) async {
    try {
      await favoritesRepository.addToFavorites(product);
      emit(const AddToFavoritesSuccess(message: 'تمت الإضافة إلى المفضلة'));

      // إعادة تحميل المفضلة
      await loadFavorites();
    } catch (e) {
      emit(AddToFavoritesError(message: e.toString()));
      await loadFavorites();
    }
  }

  // ═══════════════════════════════════════════
  // 🗑️ Remove from Favorites
  // ═══════════════════════════════════════════
  Future<void> removeFromFavorites(int productId) async {
    try {
      await favoritesRepository.removeFromFavorites(productId);
      emit(const RemoveFromFavoritesSuccess(message: 'تمت الإزالة من المفضلة'));
      await loadFavorites();
    } catch (e) {
      emit(RemoveFromFavoritesError(message: e.toString()));
      await loadFavorites();
    }
  }

  // ═══════════════════════════════════════════
  // 🔄 Toggle Favorite
  // ═══════════════════════════════════════════
  Future<void> toggleFavorite(ProductModel product) async {
    try {
      final isFav = await favoritesRepository.isFavorite(product.id);

      if (isFav) {
        await removeFromFavorites(product.id);
      } else {
        await addToFavorites(product);
      }
    } catch (e) {
      emit(FavoritesError(message: e.toString()));
    }
  }

  // ═══════════════════════════════════════════
  // ✅ Check if Favorite
  // ═══════════════════════════════════════════
  Future<bool> isFavorite(int productId) async {
    try {
      return await favoritesRepository.isFavorite(productId);
    } catch (e) {
      return false;
    }
  }

  // ═══════════════════════════════════════════
  // 🗑️ Clear Favorites
  // ═══════════════════════════════════════════
  Future<void> clearFavorites() async {
    try {
      await favoritesRepository.clearFavorites();
      emit(const FavoritesLoaded(favorites: [], count: 0));
    } catch (e) {
      emit(FavoritesError(message: e.toString()));
    }
  }
}