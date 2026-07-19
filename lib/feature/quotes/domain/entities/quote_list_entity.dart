import 'package:equatable/equatable.dart';
import 'quote_entity.dart';

class QuoteListEntity extends Equatable {
  final List<QuoteEntity> quotes;
  final int total;
  final int skip;
  final int limit;

  const QuoteListEntity({
    required this.quotes,
    required this.total,
    required this.skip,
    required this.limit,
  });

  QuoteListEntity copyWith({
    List<QuoteEntity>? quotes,
    int? total,
    int? skip,
    int? limit,
  }) {
    return QuoteListEntity(
      quotes: quotes ?? this.quotes,
      total: total ?? this.total,
      skip: skip ?? this.skip,
      limit: limit ?? this.limit,
    );
  }

  @override
  List<Object?> get props => [quotes, total, skip, limit];
}
