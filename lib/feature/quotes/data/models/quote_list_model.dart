import '../../domain/entities/quote_list_entity.dart';
import 'quote_model.dart';

class QuoteListModel extends QuoteListEntity {
  const QuoteListModel({
    required super.quotes,
    required super.total,
    required super.skip,
    required super.limit,
  });

  factory QuoteListModel.fromJson(Map<String, dynamic> json) {
    return QuoteListModel(
      quotes: (json['quotes'] as List? ?? [])
          .map((e) => QuoteModel.fromJson(e))
          .toList(),
      total: json['total'] ?? 0,
      skip: json['skip'] ?? 0,
      limit: json['limit'] ?? 0,
    );
  }
}
