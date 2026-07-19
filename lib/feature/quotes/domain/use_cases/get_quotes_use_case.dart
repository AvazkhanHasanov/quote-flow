import '../../../../core/utils/result.dart';
import '../entities/quote_list_entity.dart';
import '../repositories/quotes_repository.dart';

class GetQuotesUseCase {
  final QuotesRepository repository;

  GetQuotesUseCase({required this.repository});

  Future<Result<QuoteListEntity>> call({int limit = 20, int skip = 0}) async {
    return await repository.getQuotes(limit: limit, skip: skip);
  }
}
