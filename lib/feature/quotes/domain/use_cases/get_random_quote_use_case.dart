import '../../../../core/utils/result.dart';
import '../entities/quote_entity.dart';
import '../repositories/quotes_repository.dart';

class GetRandomQuoteUseCase {
  final QuotesRepository repository;

  GetRandomQuoteUseCase({required this.repository});

  Future<Result<QuoteEntity>> call() async {
    return await repository.getRandomQuote();
  }
}
