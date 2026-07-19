import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/constants/variables.dart';
import '../../domain/entities/quote_entity.dart';
import '../../domain/entities/quote_list_entity.dart';

part 'quotes_state.freezed.dart';

@freezed
abstract class QuotesState with _$QuotesState {
  const factory QuotesState({
    required Status status,
    required QuoteEntity? randomQuote,
    required QuoteEntity? selectedQuote,
    required QuoteListEntity? quotesList,
    required String? errorMessage,
  }) = _QuotesState;

  factory QuotesState.initial() =>  QuotesState(
        status: Status.idle,
        randomQuote: null,
        selectedQuote: null,
        quotesList: null,
        errorMessage: null,
      );
}
