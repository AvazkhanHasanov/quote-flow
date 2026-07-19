import '../../../../core/utils/result.dart';
import '../entities/quote_entity.dart';
import '../entities/quote_list_entity.dart';

abstract class QuotesRepository {
  Future<Result<QuoteEntity>> getRandomQuote();
  Future<Result<QuoteEntity>> getQuoteById(int id);
  Future<Result<QuoteListEntity>> getQuotes({int limit = 20, int skip = 0});
}
