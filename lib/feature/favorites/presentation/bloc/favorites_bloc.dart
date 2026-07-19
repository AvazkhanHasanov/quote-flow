import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/services/storage_service.dart';
import '../../../quotes/domain/entities/quote_entity.dart';
import '../../../quotes/data/models/quote_model.dart';

part 'favorites_event.dart';
part 'favorites_state.dart';

class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  final StorageService _storage;

  FavoritesBloc(this._storage) : super(const FavoritesState()) {
    on<LoadFavorites>(_onLoadFavorites);
    on<ToggleFavorite>(_onToggleFavorite);
  }

  void _onLoadFavorites(LoadFavorites event, Emitter<FavoritesState> emit) {
    final maps = _storage.getFavorites();
    final favorites = maps.map((e) => QuoteModel.fromJson(e)).toList();
    emit(FavoritesState(favorites: favorites));
  }

  Future<void> _onToggleFavorite(ToggleFavorite event, Emitter<FavoritesState> emit) async {
    final favorites = List<QuoteEntity>.from(state.favorites);
    final index = favorites.indexWhere((e) => e.id == event.quote.id);

    if (index >= 0) {
      favorites.removeAt(index);
    } else {
      favorites.add(event.quote);
    }

    emit(FavoritesState(favorites: favorites));
    
    // Save to storage
    final maps = favorites.map((e) {
      if (e is QuoteModel) return e.toJson();
      return QuoteModel(id: e.id, quote: e.quote, author: e.author).toJson();
    }).toList();
    
    await _storage.saveFavorites(maps);
  }
}
