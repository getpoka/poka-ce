// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'calendar_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CalendarScheduledItem {

/// Identifier of the recurring schedule or debt this item was projected from.
 String get sourceId;/// Whether the item comes from a recurring schedule or a debt.
 CalendarScheduledKind get kind;/// Calendar date of the occurrence as a LocalDate (`YYYY-MM-DD`).
 String get date;/// Amount in minor units.
 int get amount;/// Direction of the money movement.
 TransactionType get type;/// Category of the recurring schedule, when any.
 String? get categoryId;/// Free-text label: the recurring note or the debt counterpart's name.
 String? get title;/// Repeat period for recurring items.
 RecurringPeriod? get period;/// Debt direction for debt items.
 DebtType? get debtType;
/// Create a copy of CalendarScheduledItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarScheduledItemCopyWith<CalendarScheduledItem> get copyWith => _$CalendarScheduledItemCopyWithImpl<CalendarScheduledItem>(this as CalendarScheduledItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CalendarScheduledItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarScheduledItem&&(identical(other.sourceId, _this.sourceId) || other.sourceId == _this.sourceId)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.period, _this.period) || other.period == _this.period)&&(identical(other.debtType, _this.debtType) || other.debtType == _this.debtType));
}


@override
int get hashCode {
  final _this = this as CalendarScheduledItem;
  return Object.hash(runtimeType,_this.sourceId,_this.kind,_this.date,_this.amount,_this.type,_this.categoryId,_this.title,_this.period,_this.debtType);
}

@override
String toString() {
  final _this = this as CalendarScheduledItem;
  return 'CalendarScheduledItem(sourceId: ${_this.sourceId}, kind: ${_this.kind}, date: ${_this.date}, amount: ${_this.amount}, type: ${_this.type}, categoryId: ${_this.categoryId}, title: ${_this.title}, period: ${_this.period}, debtType: ${_this.debtType})';
}


}

/// @nodoc
abstract mixin class $CalendarScheduledItemCopyWith<$Res>  {
  factory $CalendarScheduledItemCopyWith(CalendarScheduledItem value, $Res Function(CalendarScheduledItem) _then) = _$CalendarScheduledItemCopyWithImpl;
@useResult
$Res call({
 String sourceId, CalendarScheduledKind kind, String date, int amount, TransactionType type, String? categoryId, String? title, RecurringPeriod? period, DebtType? debtType
});




}
/// @nodoc
class _$CalendarScheduledItemCopyWithImpl<$Res>
    implements $CalendarScheduledItemCopyWith<$Res> {
  _$CalendarScheduledItemCopyWithImpl(this._self, this._then);

  final CalendarScheduledItem _self;
  final $Res Function(CalendarScheduledItem) _then;

/// Create a copy of CalendarScheduledItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sourceId = null,Object? kind = null,Object? date = null,Object? amount = null,Object? type = null,Object? categoryId = freezed,Object? title = freezed,Object? period = freezed,Object? debtType = freezed,}) {
  return _then(CalendarScheduledItem(
sourceId: null == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as CalendarScheduledKind,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,period: freezed == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as RecurringPeriod?,debtType: freezed == debtType ? _self.debtType : debtType // ignore: cast_nullable_to_non_nullable
as DebtType?,
  ));
}

}


/// Adds pattern-matching-related methods to [CalendarScheduledItem].
extension CalendarScheduledItemPatterns on CalendarScheduledItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalendarScheduledItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalendarScheduledItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalendarScheduledItem value)  $default,){
final _that = this;
switch (_that) {
case _CalendarScheduledItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalendarScheduledItem value)?  $default,){
final _that = this;
switch (_that) {
case _CalendarScheduledItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sourceId,  CalendarScheduledKind kind,  String date,  int amount,  TransactionType type,  String? categoryId,  String? title,  RecurringPeriod? period,  DebtType? debtType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalendarScheduledItem() when $default != null:
return $default(_that.sourceId,_that.kind,_that.date,_that.amount,_that.type,_that.categoryId,_that.title,_that.period,_that.debtType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sourceId,  CalendarScheduledKind kind,  String date,  int amount,  TransactionType type,  String? categoryId,  String? title,  RecurringPeriod? period,  DebtType? debtType)  $default,) {final _that = this;
switch (_that) {
case _CalendarScheduledItem():
return $default(_that.sourceId,_that.kind,_that.date,_that.amount,_that.type,_that.categoryId,_that.title,_that.period,_that.debtType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sourceId,  CalendarScheduledKind kind,  String date,  int amount,  TransactionType type,  String? categoryId,  String? title,  RecurringPeriod? period,  DebtType? debtType)?  $default,) {final _that = this;
switch (_that) {
case _CalendarScheduledItem() when $default != null:
return $default(_that.sourceId,_that.kind,_that.date,_that.amount,_that.type,_that.categoryId,_that.title,_that.period,_that.debtType);case _:
  return null;

}
}

}

/// @nodoc


class _CalendarScheduledItem implements CalendarScheduledItem {
  const _CalendarScheduledItem({required this.sourceId, required this.kind, required this.date, required this.amount, required this.type, this.categoryId, this.title, this.period, this.debtType});
  

/// Identifier of the recurring schedule or debt this item was projected from.
@override final  String sourceId;
/// Whether the item comes from a recurring schedule or a debt.
@override final  CalendarScheduledKind kind;
/// Calendar date of the occurrence as a LocalDate (`YYYY-MM-DD`).
@override final  String date;
/// Amount in minor units.
@override final  int amount;
/// Direction of the money movement.
@override final  TransactionType type;
/// Category of the recurring schedule, when any.
@override final  String? categoryId;
/// Free-text label: the recurring note or the debt counterpart's name.
@override final  String? title;
/// Repeat period for recurring items.
@override final  RecurringPeriod? period;
/// Debt direction for debt items.
@override final  DebtType? debtType;

/// Create a copy of CalendarScheduledItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalendarScheduledItemCopyWith<_CalendarScheduledItem> get copyWith => __$CalendarScheduledItemCopyWithImpl<_CalendarScheduledItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarScheduledItem&&(identical(other.sourceId, sourceId) || other.sourceId == sourceId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.date, date) || other.date == date)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.type, type) || other.type == type)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.title, title) || other.title == title)&&(identical(other.period, period) || other.period == period)&&(identical(other.debtType, debtType) || other.debtType == debtType));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sourceId,kind,date,amount,type,categoryId,title,period,debtType);
}

@override
String toString() {
    return 'CalendarScheduledItem(sourceId: $sourceId, kind: $kind, date: $date, amount: $amount, type: $type, categoryId: $categoryId, title: $title, period: $period, debtType: $debtType)';
}


}

/// @nodoc
abstract mixin class _$CalendarScheduledItemCopyWith<$Res> implements $CalendarScheduledItemCopyWith<$Res> {
  factory _$CalendarScheduledItemCopyWith(_CalendarScheduledItem value, $Res Function(_CalendarScheduledItem) _then) = __$CalendarScheduledItemCopyWithImpl;
@override @useResult
$Res call({
 String sourceId, CalendarScheduledKind kind, String date, int amount, TransactionType type, String? categoryId, String? title, RecurringPeriod? period, DebtType? debtType
});




}
/// @nodoc
class __$CalendarScheduledItemCopyWithImpl<$Res>
    implements _$CalendarScheduledItemCopyWith<$Res> {
  __$CalendarScheduledItemCopyWithImpl(this._self, this._then);

  final _CalendarScheduledItem _self;
  final $Res Function(_CalendarScheduledItem) _then;

/// Create a copy of CalendarScheduledItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sourceId = null,Object? kind = null,Object? date = null,Object? amount = null,Object? type = null,Object? categoryId = freezed,Object? title = freezed,Object? period = freezed,Object? debtType = freezed,}) {
  return _then(_CalendarScheduledItem(
sourceId: null == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as CalendarScheduledKind,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,period: freezed == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as RecurringPeriod?,debtType: freezed == debtType ? _self.debtType : debtType // ignore: cast_nullable_to_non_nullable
as DebtType?,
  ));
}


}

/// @nodoc
mixin _$CalendarDaySummary {

/// Calendar date as a LocalDate (`YYYY-MM-DD`).
 String get date;/// Total income recorded on the date, in minor units.
 int get income;/// Total expense recorded on the date, in minor units.
 int get expense;/// Number of transactions recorded on the date.
 int get transactionCount;/// Heat level of the date's expense relative to the busiest day in view (0 = none, 4 = highest).
 int get intensity;/// Number of scheduled items falling on the date.
 int get scheduledCount;
/// Create a copy of CalendarDaySummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarDaySummaryCopyWith<CalendarDaySummary> get copyWith => _$CalendarDaySummaryCopyWithImpl<CalendarDaySummary>(this as CalendarDaySummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CalendarDaySummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarDaySummary&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.income, _this.income) || other.income == _this.income)&&(identical(other.expense, _this.expense) || other.expense == _this.expense)&&(identical(other.transactionCount, _this.transactionCount) || other.transactionCount == _this.transactionCount)&&(identical(other.intensity, _this.intensity) || other.intensity == _this.intensity)&&(identical(other.scheduledCount, _this.scheduledCount) || other.scheduledCount == _this.scheduledCount));
}


@override
int get hashCode {
  final _this = this as CalendarDaySummary;
  return Object.hash(runtimeType,_this.date,_this.income,_this.expense,_this.transactionCount,_this.intensity,_this.scheduledCount);
}

@override
String toString() {
  final _this = this as CalendarDaySummary;
  return 'CalendarDaySummary(date: ${_this.date}, income: ${_this.income}, expense: ${_this.expense}, transactionCount: ${_this.transactionCount}, intensity: ${_this.intensity}, scheduledCount: ${_this.scheduledCount})';
}


}

/// @nodoc
abstract mixin class $CalendarDaySummaryCopyWith<$Res>  {
  factory $CalendarDaySummaryCopyWith(CalendarDaySummary value, $Res Function(CalendarDaySummary) _then) = _$CalendarDaySummaryCopyWithImpl;
@useResult
$Res call({
 String date, int income, int expense, int transactionCount, int intensity, int scheduledCount
});




}
/// @nodoc
class _$CalendarDaySummaryCopyWithImpl<$Res>
    implements $CalendarDaySummaryCopyWith<$Res> {
  _$CalendarDaySummaryCopyWithImpl(this._self, this._then);

  final CalendarDaySummary _self;
  final $Res Function(CalendarDaySummary) _then;

/// Create a copy of CalendarDaySummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? income = null,Object? expense = null,Object? transactionCount = null,Object? intensity = null,Object? scheduledCount = null,}) {
  return _then(CalendarDaySummary(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,income: null == income ? _self.income : income // ignore: cast_nullable_to_non_nullable
as int,expense: null == expense ? _self.expense : expense // ignore: cast_nullable_to_non_nullable
as int,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount // ignore: cast_nullable_to_non_nullable
as int,intensity: null == intensity ? _self.intensity : intensity // ignore: cast_nullable_to_non_nullable
as int,scheduledCount: null == scheduledCount ? _self.scheduledCount : scheduledCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CalendarDaySummary].
extension CalendarDaySummaryPatterns on CalendarDaySummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalendarDaySummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalendarDaySummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalendarDaySummary value)  $default,){
final _that = this;
switch (_that) {
case _CalendarDaySummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalendarDaySummary value)?  $default,){
final _that = this;
switch (_that) {
case _CalendarDaySummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  int income,  int expense,  int transactionCount,  int intensity,  int scheduledCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalendarDaySummary() when $default != null:
return $default(_that.date,_that.income,_that.expense,_that.transactionCount,_that.intensity,_that.scheduledCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  int income,  int expense,  int transactionCount,  int intensity,  int scheduledCount)  $default,) {final _that = this;
switch (_that) {
case _CalendarDaySummary():
return $default(_that.date,_that.income,_that.expense,_that.transactionCount,_that.intensity,_that.scheduledCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  int income,  int expense,  int transactionCount,  int intensity,  int scheduledCount)?  $default,) {final _that = this;
switch (_that) {
case _CalendarDaySummary() when $default != null:
return $default(_that.date,_that.income,_that.expense,_that.transactionCount,_that.intensity,_that.scheduledCount);case _:
  return null;

}
}

}

/// @nodoc


class _CalendarDaySummary implements CalendarDaySummary {
  const _CalendarDaySummary({required this.date, this.income = 0, this.expense = 0, this.transactionCount = 0, this.intensity = 0, this.scheduledCount = 0});
  

/// Calendar date as a LocalDate (`YYYY-MM-DD`).
@override final  String date;
/// Total income recorded on the date, in minor units.
@override@JsonKey() final  int income;
/// Total expense recorded on the date, in minor units.
@override@JsonKey() final  int expense;
/// Number of transactions recorded on the date.
@override@JsonKey() final  int transactionCount;
/// Heat level of the date's expense relative to the busiest day in view (0 = none, 4 = highest).
@override@JsonKey() final  int intensity;
/// Number of scheduled items falling on the date.
@override@JsonKey() final  int scheduledCount;

/// Create a copy of CalendarDaySummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalendarDaySummaryCopyWith<_CalendarDaySummary> get copyWith => __$CalendarDaySummaryCopyWithImpl<_CalendarDaySummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarDaySummary&&(identical(other.date, date) || other.date == date)&&(identical(other.income, income) || other.income == income)&&(identical(other.expense, expense) || other.expense == expense)&&(identical(other.transactionCount, transactionCount) || other.transactionCount == transactionCount)&&(identical(other.intensity, intensity) || other.intensity == intensity)&&(identical(other.scheduledCount, scheduledCount) || other.scheduledCount == scheduledCount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date,income,expense,transactionCount,intensity,scheduledCount);
}

@override
String toString() {
    return 'CalendarDaySummary(date: $date, income: $income, expense: $expense, transactionCount: $transactionCount, intensity: $intensity, scheduledCount: $scheduledCount)';
}


}

/// @nodoc
abstract mixin class _$CalendarDaySummaryCopyWith<$Res> implements $CalendarDaySummaryCopyWith<$Res> {
  factory _$CalendarDaySummaryCopyWith(_CalendarDaySummary value, $Res Function(_CalendarDaySummary) _then) = __$CalendarDaySummaryCopyWithImpl;
@override @useResult
$Res call({
 String date, int income, int expense, int transactionCount, int intensity, int scheduledCount
});




}
/// @nodoc
class __$CalendarDaySummaryCopyWithImpl<$Res>
    implements _$CalendarDaySummaryCopyWith<$Res> {
  __$CalendarDaySummaryCopyWithImpl(this._self, this._then);

  final _CalendarDaySummary _self;
  final $Res Function(_CalendarDaySummary) _then;

/// Create a copy of CalendarDaySummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? income = null,Object? expense = null,Object? transactionCount = null,Object? intensity = null,Object? scheduledCount = null,}) {
  return _then(_CalendarDaySummary(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,income: null == income ? _self.income : income // ignore: cast_nullable_to_non_nullable
as int,expense: null == expense ? _self.expense : expense // ignore: cast_nullable_to_non_nullable
as int,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount // ignore: cast_nullable_to_non_nullable
as int,intensity: null == intensity ? _self.intensity : intensity // ignore: cast_nullable_to_non_nullable
as int,scheduledCount: null == scheduledCount ? _self.scheduledCount : scheduledCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$CalendarMonthData {

/// First day of the month.
 DateTime get month;/// One summary per day of the month, in order.
 List<CalendarDaySummary> get days;/// Total income for the month, in minor units.
 int get totalIncome;/// Total expense for the month, in minor units.
 int get totalExpense;/// Average expense per elapsed day of the month, in minor units.
 int get averageDailyExpense;/// Number of days in the month with at least one expense.
 int get spendingDays;
/// Create a copy of CalendarMonthData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarMonthDataCopyWith<CalendarMonthData> get copyWith => _$CalendarMonthDataCopyWithImpl<CalendarMonthData>(this as CalendarMonthData, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CalendarMonthData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarMonthData&&(identical(other.month, _this.month) || other.month == _this.month)&&const DeepCollectionEquality().equals(other.days, _this.days)&&(identical(other.totalIncome, _this.totalIncome) || other.totalIncome == _this.totalIncome)&&(identical(other.totalExpense, _this.totalExpense) || other.totalExpense == _this.totalExpense)&&(identical(other.averageDailyExpense, _this.averageDailyExpense) || other.averageDailyExpense == _this.averageDailyExpense)&&(identical(other.spendingDays, _this.spendingDays) || other.spendingDays == _this.spendingDays));
}


@override
int get hashCode {
  final _this = this as CalendarMonthData;
  return Object.hash(runtimeType,_this.month,const DeepCollectionEquality().hash(_this.days),_this.totalIncome,_this.totalExpense,_this.averageDailyExpense,_this.spendingDays);
}

@override
String toString() {
  final _this = this as CalendarMonthData;
  return 'CalendarMonthData(month: ${_this.month}, days: ${_this.days}, totalIncome: ${_this.totalIncome}, totalExpense: ${_this.totalExpense}, averageDailyExpense: ${_this.averageDailyExpense}, spendingDays: ${_this.spendingDays})';
}


}

/// @nodoc
abstract mixin class $CalendarMonthDataCopyWith<$Res>  {
  factory $CalendarMonthDataCopyWith(CalendarMonthData value, $Res Function(CalendarMonthData) _then) = _$CalendarMonthDataCopyWithImpl;
@useResult
$Res call({
 DateTime month, List<CalendarDaySummary> days, int totalIncome, int totalExpense, int averageDailyExpense, int spendingDays
});




}
/// @nodoc
class _$CalendarMonthDataCopyWithImpl<$Res>
    implements $CalendarMonthDataCopyWith<$Res> {
  _$CalendarMonthDataCopyWithImpl(this._self, this._then);

  final CalendarMonthData _self;
  final $Res Function(CalendarMonthData) _then;

/// Create a copy of CalendarMonthData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? month = null,Object? days = null,Object? totalIncome = null,Object? totalExpense = null,Object? averageDailyExpense = null,Object? spendingDays = null,}) {
  return _then(CalendarMonthData(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as DateTime,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<CalendarDaySummary>,totalIncome: null == totalIncome ? _self.totalIncome : totalIncome // ignore: cast_nullable_to_non_nullable
as int,totalExpense: null == totalExpense ? _self.totalExpense : totalExpense // ignore: cast_nullable_to_non_nullable
as int,averageDailyExpense: null == averageDailyExpense ? _self.averageDailyExpense : averageDailyExpense // ignore: cast_nullable_to_non_nullable
as int,spendingDays: null == spendingDays ? _self.spendingDays : spendingDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CalendarMonthData].
extension CalendarMonthDataPatterns on CalendarMonthData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalendarMonthData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalendarMonthData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalendarMonthData value)  $default,){
final _that = this;
switch (_that) {
case _CalendarMonthData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalendarMonthData value)?  $default,){
final _that = this;
switch (_that) {
case _CalendarMonthData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime month,  List<CalendarDaySummary> days,  int totalIncome,  int totalExpense,  int averageDailyExpense,  int spendingDays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalendarMonthData() when $default != null:
return $default(_that.month,_that.days,_that.totalIncome,_that.totalExpense,_that.averageDailyExpense,_that.spendingDays);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime month,  List<CalendarDaySummary> days,  int totalIncome,  int totalExpense,  int averageDailyExpense,  int spendingDays)  $default,) {final _that = this;
switch (_that) {
case _CalendarMonthData():
return $default(_that.month,_that.days,_that.totalIncome,_that.totalExpense,_that.averageDailyExpense,_that.spendingDays);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime month,  List<CalendarDaySummary> days,  int totalIncome,  int totalExpense,  int averageDailyExpense,  int spendingDays)?  $default,) {final _that = this;
switch (_that) {
case _CalendarMonthData() when $default != null:
return $default(_that.month,_that.days,_that.totalIncome,_that.totalExpense,_that.averageDailyExpense,_that.spendingDays);case _:
  return null;

}
}

}

/// @nodoc


class _CalendarMonthData implements CalendarMonthData {
  const _CalendarMonthData({required this.month,  List<CalendarDaySummary> days = const [], this.totalIncome = 0, this.totalExpense = 0, this.averageDailyExpense = 0, this.spendingDays = 0}): _days = days;
  

/// First day of the month.
@override final  DateTime month;
/// One summary per day of the month, in order.
 final  List<CalendarDaySummary> _days;
/// One summary per day of the month, in order.
@override@JsonKey() List<CalendarDaySummary> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}

/// Total income for the month, in minor units.
@override@JsonKey() final  int totalIncome;
/// Total expense for the month, in minor units.
@override@JsonKey() final  int totalExpense;
/// Average expense per elapsed day of the month, in minor units.
@override@JsonKey() final  int averageDailyExpense;
/// Number of days in the month with at least one expense.
@override@JsonKey() final  int spendingDays;

/// Create a copy of CalendarMonthData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalendarMonthDataCopyWith<_CalendarMonthData> get copyWith => __$CalendarMonthDataCopyWithImpl<_CalendarMonthData>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarMonthData&&(identical(other.month, month) || other.month == month)&&const DeepCollectionEquality().equals(other.days, _days)&&(identical(other.totalIncome, totalIncome) || other.totalIncome == totalIncome)&&(identical(other.totalExpense, totalExpense) || other.totalExpense == totalExpense)&&(identical(other.averageDailyExpense, averageDailyExpense) || other.averageDailyExpense == averageDailyExpense)&&(identical(other.spendingDays, spendingDays) || other.spendingDays == spendingDays));
}


@override
int get hashCode {
    return Object.hash(runtimeType,month,const DeepCollectionEquality().hash(_days),totalIncome,totalExpense,averageDailyExpense,spendingDays);
}

@override
String toString() {
    return 'CalendarMonthData(month: $month, days: $days, totalIncome: $totalIncome, totalExpense: $totalExpense, averageDailyExpense: $averageDailyExpense, spendingDays: $spendingDays)';
}


}

/// @nodoc
abstract mixin class _$CalendarMonthDataCopyWith<$Res> implements $CalendarMonthDataCopyWith<$Res> {
  factory _$CalendarMonthDataCopyWith(_CalendarMonthData value, $Res Function(_CalendarMonthData) _then) = __$CalendarMonthDataCopyWithImpl;
@override @useResult
$Res call({
 DateTime month, List<CalendarDaySummary> days, int totalIncome, int totalExpense, int averageDailyExpense, int spendingDays
});




}
/// @nodoc
class __$CalendarMonthDataCopyWithImpl<$Res>
    implements _$CalendarMonthDataCopyWith<$Res> {
  __$CalendarMonthDataCopyWithImpl(this._self, this._then);

  final _CalendarMonthData _self;
  final $Res Function(_CalendarMonthData) _then;

/// Create a copy of CalendarMonthData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = null,Object? days = null,Object? totalIncome = null,Object? totalExpense = null,Object? averageDailyExpense = null,Object? spendingDays = null,}) {
  return _then(_CalendarMonthData(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as DateTime,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<CalendarDaySummary>,totalIncome: null == totalIncome ? _self.totalIncome : totalIncome // ignore: cast_nullable_to_non_nullable
as int,totalExpense: null == totalExpense ? _self.totalExpense : totalExpense // ignore: cast_nullable_to_non_nullable
as int,averageDailyExpense: null == averageDailyExpense ? _self.averageDailyExpense : averageDailyExpense // ignore: cast_nullable_to_non_nullable
as int,spendingDays: null == spendingDays ? _self.spendingDays : spendingDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$SpendingHeatmapData {

/// First date in the grid (always a Monday).
 DateTime get start;/// Last date in the grid (today).
 DateTime get end;/// One summary per date from [start] to [end], in order.
 List<CalendarDaySummary> get days;/// Total expense across the window, in minor units.
 int get totalExpense;/// Number of days in the window with at least one expense.
 int get spendingDays;
/// Create a copy of SpendingHeatmapData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpendingHeatmapDataCopyWith<SpendingHeatmapData> get copyWith => _$SpendingHeatmapDataCopyWithImpl<SpendingHeatmapData>(this as SpendingHeatmapData, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SpendingHeatmapData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpendingHeatmapData&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.end, _this.end) || other.end == _this.end)&&const DeepCollectionEquality().equals(other.days, _this.days)&&(identical(other.totalExpense, _this.totalExpense) || other.totalExpense == _this.totalExpense)&&(identical(other.spendingDays, _this.spendingDays) || other.spendingDays == _this.spendingDays));
}


@override
int get hashCode {
  final _this = this as SpendingHeatmapData;
  return Object.hash(runtimeType,_this.start,_this.end,const DeepCollectionEquality().hash(_this.days),_this.totalExpense,_this.spendingDays);
}

@override
String toString() {
  final _this = this as SpendingHeatmapData;
  return 'SpendingHeatmapData(start: ${_this.start}, end: ${_this.end}, days: ${_this.days}, totalExpense: ${_this.totalExpense}, spendingDays: ${_this.spendingDays})';
}


}

/// @nodoc
abstract mixin class $SpendingHeatmapDataCopyWith<$Res>  {
  factory $SpendingHeatmapDataCopyWith(SpendingHeatmapData value, $Res Function(SpendingHeatmapData) _then) = _$SpendingHeatmapDataCopyWithImpl;
@useResult
$Res call({
 DateTime start, DateTime end, List<CalendarDaySummary> days, int totalExpense, int spendingDays
});




}
/// @nodoc
class _$SpendingHeatmapDataCopyWithImpl<$Res>
    implements $SpendingHeatmapDataCopyWith<$Res> {
  _$SpendingHeatmapDataCopyWithImpl(this._self, this._then);

  final SpendingHeatmapData _self;
  final $Res Function(SpendingHeatmapData) _then;

/// Create a copy of SpendingHeatmapData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? start = null,Object? end = null,Object? days = null,Object? totalExpense = null,Object? spendingDays = null,}) {
  return _then(SpendingHeatmapData(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as DateTime,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<CalendarDaySummary>,totalExpense: null == totalExpense ? _self.totalExpense : totalExpense // ignore: cast_nullable_to_non_nullable
as int,spendingDays: null == spendingDays ? _self.spendingDays : spendingDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SpendingHeatmapData].
extension SpendingHeatmapDataPatterns on SpendingHeatmapData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpendingHeatmapData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpendingHeatmapData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpendingHeatmapData value)  $default,){
final _that = this;
switch (_that) {
case _SpendingHeatmapData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpendingHeatmapData value)?  $default,){
final _that = this;
switch (_that) {
case _SpendingHeatmapData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime start,  DateTime end,  List<CalendarDaySummary> days,  int totalExpense,  int spendingDays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpendingHeatmapData() when $default != null:
return $default(_that.start,_that.end,_that.days,_that.totalExpense,_that.spendingDays);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime start,  DateTime end,  List<CalendarDaySummary> days,  int totalExpense,  int spendingDays)  $default,) {final _that = this;
switch (_that) {
case _SpendingHeatmapData():
return $default(_that.start,_that.end,_that.days,_that.totalExpense,_that.spendingDays);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime start,  DateTime end,  List<CalendarDaySummary> days,  int totalExpense,  int spendingDays)?  $default,) {final _that = this;
switch (_that) {
case _SpendingHeatmapData() when $default != null:
return $default(_that.start,_that.end,_that.days,_that.totalExpense,_that.spendingDays);case _:
  return null;

}
}

}

/// @nodoc


class _SpendingHeatmapData implements SpendingHeatmapData {
  const _SpendingHeatmapData({required this.start, required this.end,  List<CalendarDaySummary> days = const [], this.totalExpense = 0, this.spendingDays = 0}): _days = days;
  

/// First date in the grid (always a Monday).
@override final  DateTime start;
/// Last date in the grid (today).
@override final  DateTime end;
/// One summary per date from [start] to [end], in order.
 final  List<CalendarDaySummary> _days;
/// One summary per date from [start] to [end], in order.
@override@JsonKey() List<CalendarDaySummary> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}

/// Total expense across the window, in minor units.
@override@JsonKey() final  int totalExpense;
/// Number of days in the window with at least one expense.
@override@JsonKey() final  int spendingDays;

/// Create a copy of SpendingHeatmapData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpendingHeatmapDataCopyWith<_SpendingHeatmapData> get copyWith => __$SpendingHeatmapDataCopyWithImpl<_SpendingHeatmapData>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpendingHeatmapData&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&const DeepCollectionEquality().equals(other.days, _days)&&(identical(other.totalExpense, totalExpense) || other.totalExpense == totalExpense)&&(identical(other.spendingDays, spendingDays) || other.spendingDays == spendingDays));
}


@override
int get hashCode {
    return Object.hash(runtimeType,start,end,const DeepCollectionEquality().hash(_days),totalExpense,spendingDays);
}

@override
String toString() {
    return 'SpendingHeatmapData(start: $start, end: $end, days: $days, totalExpense: $totalExpense, spendingDays: $spendingDays)';
}


}

/// @nodoc
abstract mixin class _$SpendingHeatmapDataCopyWith<$Res> implements $SpendingHeatmapDataCopyWith<$Res> {
  factory _$SpendingHeatmapDataCopyWith(_SpendingHeatmapData value, $Res Function(_SpendingHeatmapData) _then) = __$SpendingHeatmapDataCopyWithImpl;
@override @useResult
$Res call({
 DateTime start, DateTime end, List<CalendarDaySummary> days, int totalExpense, int spendingDays
});




}
/// @nodoc
class __$SpendingHeatmapDataCopyWithImpl<$Res>
    implements _$SpendingHeatmapDataCopyWith<$Res> {
  __$SpendingHeatmapDataCopyWithImpl(this._self, this._then);

  final _SpendingHeatmapData _self;
  final $Res Function(_SpendingHeatmapData) _then;

/// Create a copy of SpendingHeatmapData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? start = null,Object? end = null,Object? days = null,Object? totalExpense = null,Object? spendingDays = null,}) {
  return _then(_SpendingHeatmapData(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as DateTime,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<CalendarDaySummary>,totalExpense: null == totalExpense ? _self.totalExpense : totalExpense // ignore: cast_nullable_to_non_nullable
as int,spendingDays: null == spendingDays ? _self.spendingDays : spendingDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
