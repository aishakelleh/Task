// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'manager_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ManagerState {
  int get pageIndex;

  /// Create a copy of ManagerState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ManagerStateCopyWith<ManagerState> get copyWith =>
      _$ManagerStateCopyWithImpl<ManagerState>(
          this as ManagerState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ManagerState &&
            (identical(other.pageIndex, pageIndex) ||
                other.pageIndex == pageIndex));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pageIndex);

  @override
  String toString() {
    return 'ManagerState(pageIndex: $pageIndex)';
  }
}

/// @nodoc
abstract mixin class $ManagerStateCopyWith<$Res> {
  factory $ManagerStateCopyWith(
          ManagerState value, $Res Function(ManagerState) _then) =
      _$ManagerStateCopyWithImpl;
  @useResult
  $Res call({int pageIndex});
}

/// @nodoc
class _$ManagerStateCopyWithImpl<$Res> implements $ManagerStateCopyWith<$Res> {
  _$ManagerStateCopyWithImpl(this._self, this._then);

  final ManagerState _self;
  final $Res Function(ManagerState) _then;

  /// Create a copy of ManagerState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pageIndex = null,
  }) {
    return _then(_self.copyWith(
      pageIndex: null == pageIndex
          ? _self.pageIndex
          : pageIndex // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [ManagerState].
extension ManagerStatePatterns on ManagerState {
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
    TResult Function(_ManagerState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ManagerState() when $default != null:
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
    TResult Function(_ManagerState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ManagerState():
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
    TResult? Function(_ManagerState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ManagerState() when $default != null:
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
    TResult Function(int pageIndex)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ManagerState() when $default != null:
        return $default(_that.pageIndex);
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
    TResult Function(int pageIndex) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ManagerState():
        return $default(_that.pageIndex);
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
    TResult? Function(int pageIndex)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ManagerState() when $default != null:
        return $default(_that.pageIndex);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ManagerState implements ManagerState {
  _ManagerState({this.pageIndex = 0});

  @override
  @JsonKey()
  final int pageIndex;

  /// Create a copy of ManagerState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ManagerStateCopyWith<_ManagerState> get copyWith =>
      __$ManagerStateCopyWithImpl<_ManagerState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ManagerState &&
            (identical(other.pageIndex, pageIndex) ||
                other.pageIndex == pageIndex));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pageIndex);

  @override
  String toString() {
    return 'ManagerState(pageIndex: $pageIndex)';
  }
}

/// @nodoc
abstract mixin class _$ManagerStateCopyWith<$Res>
    implements $ManagerStateCopyWith<$Res> {
  factory _$ManagerStateCopyWith(
          _ManagerState value, $Res Function(_ManagerState) _then) =
      __$ManagerStateCopyWithImpl;
  @override
  @useResult
  $Res call({int pageIndex});
}

/// @nodoc
class __$ManagerStateCopyWithImpl<$Res>
    implements _$ManagerStateCopyWith<$Res> {
  __$ManagerStateCopyWithImpl(this._self, this._then);

  final _ManagerState _self;
  final $Res Function(_ManagerState) _then;

  /// Create a copy of ManagerState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pageIndex = null,
  }) {
    return _then(_ManagerState(
      pageIndex: null == pageIndex
          ? _self.pageIndex
          : pageIndex // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
