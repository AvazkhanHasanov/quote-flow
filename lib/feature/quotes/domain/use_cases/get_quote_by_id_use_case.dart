import '../../../../core/utils/result.dart';
import '../entities/quote_entity.dart';
import '../repositories/quotes_repository.dart';

class GetQuoteByIdUseCase {
  final QuotesRepository repository;

  GetQuoteByIdUseCase({required this.repository});

  Future<Result<QuoteEntity>> call(int id) async {
    return await repository.getQuoteById(id);
  }
}
