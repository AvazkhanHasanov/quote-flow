import '../../../../core/client.dart';
import '../../../../core/constants/network_links.dart';
import '../../../../core/utils/result.dart';
import '../models/quote_model.dart';
import '../models/quote_list_model.dart';

abstract interface class QuotesRemoteDataSource {
  Future<Result<QuoteModel>> getRandomQuote();
  Future<Result<QuoteModel>> getQuoteById(int id);
  Future<Result<QuoteListModel>> getQuotes({int limit = 20, int skip = 0});
}

class QuotesRemoteDataSourceImpl implements QuotesRemoteDataSource {
  final ApiClient _client;

  QuotesRemoteDataSourceImpl({required ApiClient client}) : _client = client;

  @override
  Future<Result<QuoteModel>> getRandomQuote() async {
    final result = await _client.get<Map<String, dynamic>>(
      NetworkLinks.randomQuote,
      baseUrl: NetworkLinks.dummyJsonBaseUrl,
    );
    return result.fold(
      (error) => Result.error(error),
      (success) => Result.ok(QuoteModel.fromJson(success)),
    );
  }

  @override
  Future<Result<QuoteModel>> getQuoteById(int id) async {
    final result = await _client.get<Map<String, dynamic>>(
      '${NetworkLinks.quotes}/$id',
      baseUrl: NetworkLinks.dummyJsonBaseUrl,
    );
    return result.fold(
      (error) => Result.error(error),
      (success) => Result.ok(QuoteModel.fromJson(success)),
    );
  }

  @override
  Future<Result<QuoteListModel>> getQuotes({int limit = 20, int skip = 0}) async {
    final result = await _client.get<Map<String, dynamic>>(
      NetworkLinks.quotes,
      baseUrl: NetworkLinks.dummyJsonBaseUrl,
      queryParams: {
        'limit': limit,
        'skip': skip,
      },
    );
    return result.fold(
      (error) => Result.error(error),
      (success) => Result.ok(QuoteListModel.fromJson(success)),
    );
  }
}
