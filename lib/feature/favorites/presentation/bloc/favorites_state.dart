part of 'favorites_bloc.dart';

class FavoritesState extends Equatable {
  final List<QuoteEntity> favorites;

  const FavoritesState({this.favorites = const []});

  @override
  List<Object?> get props => [favorites];
}
