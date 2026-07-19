import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/constants/variables.dart';
import '../../domain/use_cases/get_quote_by_id_use_case.dart';
import '../../domain/use_cases/get_quotes_use_case.dart';
import '../../domain/use_cases/get_random_quote_use_case.dart';
import 'quotes_state.dart';

part 'quotes_event.dart';

class QuotesBloc extends Bloc<QuotesEvent, QuotesState> {
  final GetRandomQuoteUseCase _getRandomQuoteUseCase;
  final GetQuotesUseCase _getQuotesUseCase;
  final GetQuoteByIdUseCase _getQuoteByIdUseCase;

  QuotesBloc({
    required GetRandomQuoteUseCase getRandomQuoteUseCase,
    required GetQuotesUseCase getQuotesUseCase,
    required GetQuoteByIdUseCase getQuoteByIdUseCase,
  })  : _getRandomQuoteUseCase = getRandomQuoteUseCase,
        _getQuotesUseCase = getQuotesUseCase,
        _getQuoteByIdUseCase = getQuoteByIdUseCase,
        super(QuotesState.initial()) {
    on<QuotesFetchInitialDataEvent>(_onFetchInitialData);
    on<QuotesFetchByIdEvent>(_onFetchById);
    on<QuotesLoadMoreEvent>(_onLoadMore);
  }

  Future<void> _onFetchInitialData(
    QuotesFetchInitialDataEvent event,
    Emitter<QuotesState> emit,
  ) async {
    emit(state.copyWith(status: Status.loading));

    final randomResult = await _getRandomQuoteUseCase();
    final quotesResult = await _getQuotesUseCase();
    
    randomResult.fold(
      (error) => emit(state.copyWith(status: Status.error, errorMessage: error.toString())),
      (randomQuote) {
        quotesResult.fold(
          (error) => emit(state.copyWith(status: Status.error, errorMessage: error.toString())),
          (quotesList) {
            emit(state.copyWith(
              status: Status.success,
              randomQuote: randomQuote,
              quotesList: quotesList,
            ));
          },
        );
      },
    );
  }

  Future<void> _onFetchById(
    QuotesFetchByIdEvent event,
    Emitter<QuotesState> emit,
  ) async {
    emit(state.copyWith(status: Status.loading));
    final result = await _getQuoteByIdUseCase(event.id);

    result.fold(
      (error) => emit(state.copyWith(status: Status.error, errorMessage: error.toString())),
      (quote) => emit(state.copyWith(status: Status.success, selectedQuote: quote)),
    );
  }

  Future<void> _onLoadMore(
    QuotesLoadMoreEvent event,
    Emitter<QuotesState> emit,
  ) async {
    if (state.quotesList == null) return;
    
    final currentSkip = state.quotesList!.skip;
    final total = state.quotesList!.total;
    
    if (currentSkip + state.quotesList!.limit >= total) return;

    final result = await _getQuotesUseCase(skip: currentSkip + state.quotesList!.limit);
    
    result.fold(
      (error) => null, // Xatolikni indamay o'tkazib yuboramiz yoki handle qilamiz
      (newList) {
        emit(state.copyWith(
          quotesList: newList.copyWith(
            quotes: [...state.quotesList!.quotes, ...newList.quotes],
          ),
        ));
      },
    );
  }
}
