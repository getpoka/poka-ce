// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'calendar_notifier.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CalendarState {

/// First day of the month shown in the grid.
 DateTime get focusedMonth;/// Date whose transactions and scheduled items are listed below the grid.
 DateTime get selectedDate;/// Per-day summaries and totals for [focusedMonth].
 CalendarMonthData get month;/// Advanced filter applied to transactions and scheduled items.
 TransactionFilter get filter;/// Transactions recorded on [selectedDate], newest first.
 List<TransactionModel> get dayTransactions;/// Recurring occurrences and debt due dates falling on [selectedDate].
 List<CalendarScheduledItem> get dayScheduled;/// Whether the underlying transaction stream has not produced data yet.
 bool get isLoading;
/// Create a copy of CalendarState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarStateCopyWith<CalendarState> get copyWith => _$CalendarStateCopyWithImpl<CalendarState>(this as CalendarState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CalendarState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarState&&(identical(other.focusedMonth, _this.focusedMonth) || other.focusedMonth == _this.focusedMonth)&&(identical(other.selectedDate, _this.selectedDate) || other.selectedDate == _this.selectedDate)&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.filter, _this.filter) || other.filter == _this.filter)&&const DeepCollectionEquality().equals(other.dayTransactions, _this.dayTransactions)&&const DeepCollectionEquality().equals(other.dayScheduled, _this.dayScheduled)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading));
}


@override
int get hashCode {
  final _this = this as CalendarState;
  return Object.hash(runtimeType,_this.focusedMonth,_this.selectedDate,_this.month,_this.filter,const DeepCollectionEquality().hash(_this.dayTransactions),const DeepCollectionEquality().hash(_this.dayScheduled),_this.isLoading);
}

@override
String toString() {
  final _this = this as CalendarState;
  return 'CalendarState(focusedMonth: ${_this.focusedMonth}, selectedDate: ${_this.selectedDate}, month: ${_this.month}, filter: ${_this.filter}, dayTransactions: ${_this.dayTransactions}, dayScheduled: ${_this.dayScheduled}, isLoading: ${_this.isLoading})';
}


}

/// @nodoc
abstract mixin class $CalendarStateCopyWith<$Res>  {
  factory $CalendarStateCopyWith(CalendarState value, $Res Function(CalendarState) _then) = _$CalendarStateCopyWithImpl;
@useResult
$Res call({
 DateTime focusedMonth, DateTime selectedDate, CalendarMonthData month, TransactionFilter filter, List<TransactionModel> dayTransactions, List<CalendarScheduledItem> dayScheduled, bool isLoading
});


$CalendarMonthDataCopyWith<$Res> get month;

}
/// @nodoc
class _$CalendarStateCopyWithImpl<$Res>
    implements $CalendarStateCopyWith<$Res> {
  _$CalendarStateCopyWithImpl(this._self, this._then);

  final CalendarState _self;
  final $Res Function(CalendarState) _then;

/// Create a copy of CalendarState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? focusedMonth = null,Object? selectedDate = null,Object? month = null,Object? filter = null,Object? dayTransactions = null,Object? dayScheduled = null,Object? isLoading = null,}) {
  return _then(CalendarState(
focusedMonth: null == focusedMonth ? _self.focusedMonth : focusedMonth // ignore: cast_nullable_to_non_nullable
as DateTime,selectedDate: null == selectedDate ? _self.selectedDate : selectedDate // ignore: cast_nullable_to_non_nullable
as DateTime,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as CalendarMonthData,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as TransactionFilter,dayTransactions: null == dayTransactions ? _self.dayTransactions : dayTransactions // ignore: cast_nullable_to_non_nullable
as List<TransactionModel>,dayScheduled: null == dayScheduled ? _self.dayScheduled : dayScheduled // ignore: cast_nullable_to_non_nullable
as List<CalendarScheduledItem>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of CalendarState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CalendarMonthDataCopyWith<$Res> get month {
  
  return $CalendarMonthDataCopyWith<$Res>(_self.month, (value) {
    return _then(_self.copyWith(month: value));
  });
}
}


/// Adds pattern-matching-related methods to [CalendarState].
extension CalendarStatePatterns on CalendarState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalendarState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalendarState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalendarState value)  $default,){
final _that = this;
switch (_that) {
case _CalendarState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalendarState value)?  $default,){
final _that = this;
switch (_that) {
case _CalendarState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime focusedMonth,  DateTime selectedDate,  CalendarMonthData month,  TransactionFilter filter,  List<TransactionModel> dayTransactions,  List<CalendarScheduledItem> dayScheduled,  bool isLoading)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalendarState() when $default != null:
return $default(_that.focusedMonth,_that.selectedDate,_that.month,_that.filter,_that.dayTransactions,_that.dayScheduled,_that.isLoading);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime focusedMonth,  DateTime selectedDate,  CalendarMonthData month,  TransactionFilter filter,  List<TransactionModel> dayTransactions,  List<CalendarScheduledItem> dayScheduled,  bool isLoading)  $default,) {final _that = this;
switch (_that) {
case _CalendarState():
return $default(_that.focusedMonth,_that.selectedDate,_that.month,_that.filter,_that.dayTransactions,_that.dayScheduled,_that.isLoading);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime focusedMonth,  DateTime selectedDate,  CalendarMonthData month,  TransactionFilter filter,  List<TransactionModel> dayTransactions,  List<CalendarScheduledItem> dayScheduled,  bool isLoading)?  $default,) {final _that = this;
switch (_that) {
case _CalendarState() when $default != null:
return $default(_that.focusedMonth,_that.selectedDate,_that.month,_that.filter,_that.dayTransactions,_that.dayScheduled,_that.isLoading);case _:
  return null;

}
}

}

/// @nodoc


class _CalendarState extends CalendarState {
  const _CalendarState({required this.focusedMonth, required this.selectedDate, required this.month, this.filter = const TransactionFilter(),  List<TransactionModel> dayTransactions = const [],  List<CalendarScheduledItem> dayScheduled = const [], this.isLoading = true}): _dayTransactions = dayTransactions,_dayScheduled = dayScheduled,super._();
  

/// First day of the month shown in the grid.
@override final  DateTime focusedMonth;
/// Date whose transactions and scheduled items are listed below the grid.
@override final  DateTime selectedDate;
/// Per-day summaries and totals for [focusedMonth].
@override final  CalendarMonthData month;
/// Advanced filter applied to transactions and scheduled items.
@override@JsonKey() final  TransactionFilter filter;
/// Transactions recorded on [selectedDate], newest first.
 final  List<TransactionModel> _dayTransactions;
/// Transactions recorded on [selectedDate], newest first.
@override@JsonKey() List<TransactionModel> get dayTransactions {
  if (_dayTransactions is EqualUnmodifiableListView) return _dayTransactions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_dayTransactions);
}

/// Recurring occurrences and debt due dates falling on [selectedDate].
 final  List<CalendarScheduledItem> _dayScheduled;
/// Recurring occurrences and debt due dates falling on [selectedDate].
@override@JsonKey() List<CalendarScheduledItem> get dayScheduled {
  if (_dayScheduled is EqualUnmodifiableListView) return _dayScheduled;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_dayScheduled);
}

/// Whether the underlying transaction stream has not produced data yet.
@override@JsonKey() final  bool isLoading;

/// Create a copy of CalendarState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalendarStateCopyWith<_CalendarState> get copyWith => __$CalendarStateCopyWithImpl<_CalendarState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarState&&(identical(other.focusedMonth, focusedMonth) || other.focusedMonth == focusedMonth)&&(identical(other.selectedDate, selectedDate) || other.selectedDate == selectedDate)&&(identical(other.month, month) || other.month == month)&&(identical(other.filter, filter) || other.filter == filter)&&const DeepCollectionEquality().equals(other.dayTransactions, _dayTransactions)&&const DeepCollectionEquality().equals(other.dayScheduled, _dayScheduled)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading));
}


@override
int get hashCode {
    return Object.hash(runtimeType,focusedMonth,selectedDate,month,filter,const DeepCollectionEquality().hash(_dayTransactions),const DeepCollectionEquality().hash(_dayScheduled),isLoading);
}

@override
String toString() {
    return 'CalendarState(focusedMonth: $focusedMonth, selectedDate: $selectedDate, month: $month, filter: $filter, dayTransactions: $dayTransactions, dayScheduled: $dayScheduled, isLoading: $isLoading)';
}


}

/// @nodoc
abstract mixin class _$CalendarStateCopyWith<$Res> implements $CalendarStateCopyWith<$Res> {
  factory _$CalendarStateCopyWith(_CalendarState value, $Res Function(_CalendarState) _then) = __$CalendarStateCopyWithImpl;
@override @useResult
$Res call({
 DateTime focusedMonth, DateTime selectedDate, CalendarMonthData month, TransactionFilter filter, List<TransactionModel> dayTransactions, List<CalendarScheduledItem> dayScheduled, bool isLoading
});


@override $CalendarMonthDataCopyWith<$Res> get month;

}
/// @nodoc
class __$CalendarStateCopyWithImpl<$Res>
    implements _$CalendarStateCopyWith<$Res> {
  __$CalendarStateCopyWithImpl(this._self, this._then);

  final _CalendarState _self;
  final $Res Function(_CalendarState) _then;

/// Create a copy of CalendarState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? focusedMonth = null,Object? selectedDate = null,Object? month = null,Object? filter = null,Object? dayTransactions = null,Object? dayScheduled = null,Object? isLoading = null,}) {
  return _then(_CalendarState(
focusedMonth: null == focusedMonth ? _self.focusedMonth : focusedMonth // ignore: cast_nullable_to_non_nullable
as DateTime,selectedDate: null == selectedDate ? _self.selectedDate : selectedDate // ignore: cast_nullable_to_non_nullable
as DateTime,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as CalendarMonthData,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as TransactionFilter,dayTransactions: null == dayTransactions ? _self._dayTransactions : dayTransactions // ignore: cast_nullable_to_non_nullable
as List<TransactionModel>,dayScheduled: null == dayScheduled ? _self._dayScheduled : dayScheduled // ignore: cast_nullable_to_non_nullable
as List<CalendarScheduledItem>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of CalendarState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CalendarMonthDataCopyWith<$Res> get month {
  
  return $CalendarMonthDataCopyWith<$Res>(_self.month, (value) {
    return _then(_self.copyWith(month: value));
  });
}
}

// dart format on
