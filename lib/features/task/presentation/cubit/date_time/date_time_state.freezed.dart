// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'date_time_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DateTimeState {
  DateTime? get selectStartDate;
  DateTime? get selectEndDate;
  DateTime? get initialSelectedDate;

  /// Create a copy of DateTimeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DateTimeStateCopyWith<DateTimeState> get copyWith =>
      _$DateTimeStateCopyWithImpl<DateTimeState>(
          this as DateTimeState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DateTimeState &&
            (identical(other.selectStartDate, selectStartDate) ||
                other.selectStartDate == selectStartDate) &&
            (identical(other.selectEndDate, selectEndDate) ||
                other.selectEndDate == selectEndDate) &&
            (identical(other.initialSelectedDate, initialSelectedDate) ||
                other.initialSelectedDate == initialSelectedDate));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, selectStartDate, selectEndDate, initialSelectedDate);

  @override
  String toString() {
    return 'DateTimeState(selectStartDate: $selectStartDate, selectEndDate: $selectEndDate, initialSelectedDate: $initialSelectedDate)';
  }
}

/// @nodoc
abstract mixin class $DateTimeStateCopyWith<$Res> {
  factory $DateTimeStateCopyWith(
          DateTimeState value, $Res Function(DateTimeState) _then) =
      _$DateTimeStateCopyWithImpl;
  @useResult
  $Res call(
      {DateTime? selectStartDate,
      DateTime? selectEndDate,
      DateTime? initialSelectedDate});
}

/// @nodoc
class _$DateTimeStateCopyWithImpl<$Res>
    implements $DateTimeStateCopyWith<$Res> {
  _$DateTimeStateCopyWithImpl(this._self, this._then);

  final DateTimeState _self;
  final $Res Function(DateTimeState) _then;

  /// Create a copy of DateTimeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? selectStartDate = freezed,
    Object? selectEndDate = freezed,
    Object? initialSelectedDate = freezed,
  }) {
    return _then(_self.copyWith(
      selectStartDate: freezed == selectStartDate
          ? _self.selectStartDate
          : selectStartDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      selectEndDate: freezed == selectEndDate
          ? _self.selectEndDate
          : selectEndDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      initialSelectedDate: freezed == initialSelectedDate
          ? _self.initialSelectedDate
          : initialSelectedDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// Adds pattern-matching-related methods to [DateTimeState].
extension DateTimeStatePatterns on DateTimeState {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_DateTimeState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DateTimeState() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_DateTimeState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DateTimeState():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_DateTimeState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DateTimeState() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(DateTime? selectStartDate, DateTime? selectEndDate,
            DateTime? initialSelectedDate)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DateTimeState() when $default != null:
        return $default(_that.selectStartDate, _that.selectEndDate,
            _that.initialSelectedDate);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(DateTime? selectStartDate, DateTime? selectEndDate,
            DateTime? initialSelectedDate)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DateTimeState():
        return $default(_that.selectStartDate, _that.selectEndDate,
            _that.initialSelectedDate);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(DateTime? selectStartDate, DateTime? selectEndDate,
            DateTime? initialSelectedDate)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DateTimeState() when $default != null:
        return $default(_that.selectStartDate, _that.selectEndDate,
            _that.initialSelectedDate);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _DateTimeState implements DateTimeState {
  _DateTimeState(
      {this.selectStartDate, this.selectEndDate, this.initialSelectedDate});

  @override
  final DateTime? selectStartDate;
  @override
  final DateTime? selectEndDate;
  @override
  final DateTime? initialSelectedDate;

  /// Create a copy of DateTimeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DateTimeStateCopyWith<_DateTimeState> get copyWith =>
      __$DateTimeStateCopyWithImpl<_DateTimeState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DateTimeState &&
            (identical(other.selectStartDate, selectStartDate) ||
                other.selectStartDate == selectStartDate) &&
            (identical(other.selectEndDate, selectEndDate) ||
                other.selectEndDate == selectEndDate) &&
            (identical(other.initialSelectedDate, initialSelectedDate) ||
                other.initialSelectedDate == initialSelectedDate));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, selectStartDate, selectEndDate, initialSelectedDate);

  @override
  String toString() {
    return 'DateTimeState(selectStartDate: $selectStartDate, selectEndDate: $selectEndDate, initialSelectedDate: $initialSelectedDate)';
  }
}

/// @nodoc
abstract mixin class _$DateTimeStateCopyWith<$Res>
    implements $DateTimeStateCopyWith<$Res> {
  factory _$DateTimeStateCopyWith(
          _DateTimeState value, $Res Function(_DateTimeState) _then) =
      __$DateTimeStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {DateTime? selectStartDate,
      DateTime? selectEndDate,
      DateTime? initialSelectedDate});
}

/// @nodoc
class __$DateTimeStateCopyWithImpl<$Res>
    implements _$DateTimeStateCopyWith<$Res> {
  __$DateTimeStateCopyWithImpl(this._self, this._then);

  final _DateTimeState _self;
  final $Res Function(_DateTimeState) _then;

  /// Create a copy of DateTimeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? selectStartDate = freezed,
    Object? selectEndDate = freezed,
    Object? initialSelectedDate = freezed,
  }) {
    return _then(_DateTimeState(
      selectStartDate: freezed == selectStartDate
          ? _self.selectStartDate
          : selectStartDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      selectEndDate: freezed == selectEndDate
          ? _self.selectEndDate
          : selectEndDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      initialSelectedDate: freezed == initialSelectedDate
          ? _self.initialSelectedDate
          : initialSelectedDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

// dart format on
