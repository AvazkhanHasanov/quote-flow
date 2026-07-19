// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quotes_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$QuotesState {

 Status get status; QuoteEntity? get randomQuote; QuoteEntity? get selectedQuote; QuoteListEntity? get quotesList; String? get errorMessage;
/// Create a copy of QuotesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuotesStateCopyWith<QuotesState> get copyWith => _$QuotesStateCopyWithImpl<QuotesState>(this as QuotesState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuotesState&&(identical(other.status, status) || other.status == status)&&(identical(other.randomQuote, randomQuote) || other.randomQuote == randomQuote)&&(identical(other.selectedQuote, selectedQuote) || other.selectedQuote == selectedQuote)&&(identical(other.quotesList, quotesList) || other.quotesList == quotesList)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,randomQuote,selectedQuote,quotesList,errorMessage);

@override
String toString() {
  return 'QuotesState(status: $status, randomQuote: $randomQuote, selectedQuote: $selectedQuote, quotesList: $quotesList, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $QuotesStateCopyWith<$Res>  {
  factory $QuotesStateCopyWith(QuotesState value, $Res Function(QuotesState) _then) = _$QuotesStateCopyWithImpl;
@useResult
$Res call({
 Status status, QuoteEntity? randomQuote, QuoteEntity? selectedQuote, QuoteListEntity? quotesList, String? errorMessage
});




}
/// @nodoc
class _$QuotesStateCopyWithImpl<$Res>
    implements $QuotesStateCopyWith<$Res> {
  _$QuotesStateCopyWithImpl(this._self, this._then);

  final QuotesState _self;
  final $Res Function(QuotesState) _then;

/// Create a copy of QuotesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? randomQuote = freezed,Object? selectedQuote = freezed,Object? quotesList = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as Status,randomQuote: freezed == randomQuote ? _self.randomQuote : randomQuote // ignore: cast_nullable_to_non_nullable
as QuoteEntity?,selectedQuote: freezed == selectedQuote ? _self.selectedQuote : selectedQuote // ignore: cast_nullable_to_non_nullable
as QuoteEntity?,quotesList: freezed == quotesList ? _self.quotesList : quotesList // ignore: cast_nullable_to_non_nullable
as QuoteListEntity?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [QuotesState].
extension QuotesStatePatterns on QuotesState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuotesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuotesState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuotesState value)  $default,){
final _that = this;
switch (_that) {
case _QuotesState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuotesState value)?  $default,){
final _that = this;
switch (_that) {
case _QuotesState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Status status,  QuoteEntity? randomQuote,  QuoteEntity? selectedQuote,  QuoteListEntity? quotesList,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuotesState() when $default != null:
return $default(_that.status,_that.randomQuote,_that.selectedQuote,_that.quotesList,_that.errorMessage);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Status status,  QuoteEntity? randomQuote,  QuoteEntity? selectedQuote,  QuoteListEntity? quotesList,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _QuotesState():
return $default(_that.status,_that.randomQuote,_that.selectedQuote,_that.quotesList,_that.errorMessage);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Status status,  QuoteEntity? randomQuote,  QuoteEntity? selectedQuote,  QuoteListEntity? quotesList,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _QuotesState() when $default != null:
return $default(_that.status,_that.randomQuote,_that.selectedQuote,_that.quotesList,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _QuotesState implements QuotesState {
  const _QuotesState({required this.status, required this.randomQuote, required this.selectedQuote, required this.quotesList, required this.errorMessage});
  

@override final  Status status;
@override final  QuoteEntity? randomQuote;
@override final  QuoteEntity? selectedQuote;
@override final  QuoteListEntity? quotesList;
@override final  String? errorMessage;

/// Create a copy of QuotesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuotesStateCopyWith<_QuotesState> get copyWith => __$QuotesStateCopyWithImpl<_QuotesState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuotesState&&(identical(other.status, status) || other.status == status)&&(identical(other.randomQuote, randomQuote) || other.randomQuote == randomQuote)&&(identical(other.selectedQuote, selectedQuote) || other.selectedQuote == selectedQuote)&&(identical(other.quotesList, quotesList) || other.quotesList == quotesList)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,randomQuote,selectedQuote,quotesList,errorMessage);

@override
String toString() {
  return 'QuotesState(status: $status, randomQuote: $randomQuote, selectedQuote: $selectedQuote, quotesList: $quotesList, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$QuotesStateCopyWith<$Res> implements $QuotesStateCopyWith<$Res> {
  factory _$QuotesStateCopyWith(_QuotesState value, $Res Function(_QuotesState) _then) = __$QuotesStateCopyWithImpl;
@override @useResult
$Res call({
 Status status, QuoteEntity? randomQuote, QuoteEntity? selectedQuote, QuoteListEntity? quotesList, String? errorMessage
});




}
/// @nodoc
class __$QuotesStateCopyWithImpl<$Res>
    implements _$QuotesStateCopyWith<$Res> {
  __$QuotesStateCopyWithImpl(this._self, this._then);

  final _QuotesState _self;
  final $Res Function(_QuotesState) _then;

/// Create a copy of QuotesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? randomQuote = freezed,Object? selectedQuote = freezed,Object? quotesList = freezed,Object? errorMessage = freezed,}) {
  return _then(_QuotesState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as Status,randomQuote: freezed == randomQuote ? _self.randomQuote : randomQuote // ignore: cast_nullable_to_non_nullable
as QuoteEntity?,selectedQuote: freezed == selectedQuote ? _self.selectedQuote : selectedQuote // ignore: cast_nullable_to_non_nullable
as QuoteEntity?,quotesList: freezed == quotesList ? _self.quotesList : quotesList // ignore: cast_nullable_to_non_nullable
as QuoteListEntity?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
