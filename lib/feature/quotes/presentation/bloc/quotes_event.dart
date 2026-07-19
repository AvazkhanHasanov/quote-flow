part of 'quotes_bloc.dart';

sealed class QuotesEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class QuotesFetchInitialDataEvent extends QuotesEvent {}

class QuotesFetchByIdEvent extends QuotesEvent {
  final int id;
  QuotesFetchByIdEvent(this.id);

  @override
  List<Object?> get props => [id];
}

class QuotesLoadMoreEvent extends QuotesEvent {}
