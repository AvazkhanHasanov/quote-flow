import '../../../../core/utils/result.dart';
import '../../domain/entities/quote_entity.dart';
import '../../domain/entities/quote_list_entity.dart';
import '../../domain/repositories/quotes_repository.dart';
import '../data_sources/quotes_remote_data_source.dart';

class QuotesRepositoryImpl implements QuotesRepository {
  final QuotesRemoteDataSource _remote;

  QuotesRepositoryImpl({required QuotesRemoteDataSource remote}) : _remote = remote;

  @override
  Future<Result<QuoteEntity>> getRandomQuote() async {
    final result = await _remote.getRandomQuote();
    return result.fold(
      (error) => Result.error(error),
      (success) => Result.ok(success),
    );
  }

  @override
  Future<Result<QuoteEntity>> getQuoteById(int id) async {
    final result = await _remote.getQuoteById(id);
    return result.fold(
      (error) => Result.error(error),
      (success) => Result.ok(success),
    );
  }

  @override
  Future<Result<QuoteListEntity>> getQuotes({int limit = 20, int skip = 0}) async {
    final result = await _remote.getQuotes(limit: limit, skip: skip);
    return result.fold(
      (error) => Result.error(error),
      (success) => Result.ok(success),
    );
  }
}
