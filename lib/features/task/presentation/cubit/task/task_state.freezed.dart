// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TaskState {
  TaskStatus get taskStatus;
  List<TaskModel> get tasks;
  String? get errorMassage;
  FilterType get activeFilter;
  List<TaskModel> get filteredTasks;

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TaskStateCopyWith<TaskState> get copyWith =>
      _$TaskStateCopyWithImpl<TaskState>(this as TaskState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TaskState &&
            (identical(other.taskStatus, taskStatus) ||
                other.taskStatus == taskStatus) &&
            const DeepCollectionEquality().equals(other.tasks, tasks) &&
            (identical(other.errorMassage, errorMassage) ||
                other.errorMassage == errorMassage) &&
            (identical(other.activeFilter, activeFilter) ||
                other.activeFilter == activeFilter) &&
            const DeepCollectionEquality()
                .equals(other.filteredTasks, filteredTasks));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      taskStatus,
      const DeepCollectionEquality().hash(tasks),
      errorMassage,
      activeFilter,
      const DeepCollectionEquality().hash(filteredTasks));

  @override
  String toString() {
    return 'TaskState(taskStatus: $taskStatus, tasks: $tasks, errorMassage: $errorMassage, activeFilter: $activeFilter, filteredTasks: $filteredTasks)';
  }
}

/// @nodoc
abstract mixin class $TaskStateCopyWith<$Res> {
  factory $TaskStateCopyWith(TaskState value, $Res Function(TaskState) _then) =
      _$TaskStateCopyWithImpl;
  @useResult
  $Res call(
      {TaskStatus taskStatus,
      List<TaskModel> tasks,
      String? errorMassage,
      FilterType activeFilter,
      List<TaskModel> filteredTasks});
}

/// @nodoc
class _$TaskStateCopyWithImpl<$Res> implements $TaskStateCopyWith<$Res> {
  _$TaskStateCopyWithImpl(this._self, this._then);

  final TaskState _self;
  final $Res Function(TaskState) _then;

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? taskStatus = null,
    Object? tasks = null,
    Object? errorMassage = freezed,
    Object? activeFilter = null,
    Object? filteredTasks = null,
  }) {
    return _then(_self.copyWith(
      taskStatus: null == taskStatus
          ? _self.taskStatus
          : taskStatus // ignore: cast_nullable_to_non_nullable
              as TaskStatus,
      tasks: null == tasks
          ? _self.tasks
          : tasks // ignore: cast_nullable_to_non_nullable
              as List<TaskModel>,
      errorMassage: freezed == errorMassage
          ? _self.errorMassage
          : errorMassage // ignore: cast_nullable_to_non_nullable
              as String?,
      activeFilter: null == activeFilter
          ? _self.activeFilter
          : activeFilter // ignore: cast_nullable_to_non_nullable
              as FilterType,
      filteredTasks: null == filteredTasks
          ? _self.filteredTasks
          : filteredTasks // ignore: cast_nullable_to_non_nullable
              as List<TaskModel>,
    ));
  }
}

/// Adds pattern-matching-related methods to [TaskState].
extension TaskStatePatterns on TaskState {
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
    TResult Function(_TaskState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TaskState() when $default != null:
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
    TResult Function(_TaskState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TaskState():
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
    TResult? Function(_TaskState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TaskState() when $default != null:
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
    TResult Function(
            TaskStatus taskStatus,
            List<TaskModel> tasks,
            String? errorMassage,
            FilterType activeFilter,
            List<TaskModel> filteredTasks)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TaskState() when $default != null:
        return $default(_that.taskStatus, _that.tasks, _that.errorMassage,
            _that.activeFilter, _that.filteredTasks);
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
    TResult Function(
            TaskStatus taskStatus,
            List<TaskModel> tasks,
            String? errorMassage,
            FilterType activeFilter,
            List<TaskModel> filteredTasks)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TaskState():
        return $default(_that.taskStatus, _that.tasks, _that.errorMassage,
            _that.activeFilter, _that.filteredTasks);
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
    TResult? Function(
            TaskStatus taskStatus,
            List<TaskModel> tasks,
            String? errorMassage,
            FilterType activeFilter,
            List<TaskModel> filteredTasks)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TaskState() when $default != null:
        return $default(_that.taskStatus, _that.tasks, _that.errorMassage,
            _that.activeFilter, _that.filteredTasks);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _TaskState implements TaskState {
  _TaskState(
      {this.taskStatus = TaskStatus.initial,
      final List<TaskModel> tasks = const [],
      this.errorMassage,
      this.activeFilter = FilterType.all,
      final List<TaskModel> filteredTasks = const []})
      : _tasks = tasks,
        _filteredTasks = filteredTasks;

  @override
  @JsonKey()
  final TaskStatus taskStatus;
  final List<TaskModel> _tasks;
  @override
  @JsonKey()
  List<TaskModel> get tasks {
    if (_tasks is EqualUnmodifiableListView) return _tasks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tasks);
  }

  @override
  final String? errorMassage;
  @override
  @JsonKey()
  final FilterType activeFilter;
  final List<TaskModel> _filteredTasks;
  @override
  @JsonKey()
  List<TaskModel> get filteredTasks {
    if (_filteredTasks is EqualUnmodifiableListView) return _filteredTasks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_filteredTasks);
  }

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TaskStateCopyWith<_TaskState> get copyWith =>
      __$TaskStateCopyWithImpl<_TaskState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TaskState &&
            (identical(other.taskStatus, taskStatus) ||
                other.taskStatus == taskStatus) &&
            const DeepCollectionEquality().equals(other._tasks, _tasks) &&
            (identical(other.errorMassage, errorMassage) ||
                other.errorMassage == errorMassage) &&
            (identical(other.activeFilter, activeFilter) ||
                other.activeFilter == activeFilter) &&
            const DeepCollectionEquality()
                .equals(other._filteredTasks, _filteredTasks));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      taskStatus,
      const DeepCollectionEquality().hash(_tasks),
      errorMassage,
      activeFilter,
      const DeepCollectionEquality().hash(_filteredTasks));

  @override
  String toString() {
    return 'TaskState(taskStatus: $taskStatus, tasks: $tasks, errorMassage: $errorMassage, activeFilter: $activeFilter, filteredTasks: $filteredTasks)';
  }
}

/// @nodoc
abstract mixin class _$TaskStateCopyWith<$Res>
    implements $TaskStateCopyWith<$Res> {
  factory _$TaskStateCopyWith(
          _TaskState value, $Res Function(_TaskState) _then) =
      __$TaskStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {TaskStatus taskStatus,
      List<TaskModel> tasks,
      String? errorMassage,
      FilterType activeFilter,
      List<TaskModel> filteredTasks});
}

/// @nodoc
class __$TaskStateCopyWithImpl<$Res> implements _$TaskStateCopyWith<$Res> {
  __$TaskStateCopyWithImpl(this._self, this._then);

  final _TaskState _self;
  final $Res Function(_TaskState) _then;

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? taskStatus = null,
    Object? tasks = null,
    Object? errorMassage = freezed,
    Object? activeFilter = null,
    Object? filteredTasks = null,
  }) {
    return _then(_TaskState(
      taskStatus: null == taskStatus
          ? _self.taskStatus
          : taskStatus // ignore: cast_nullable_to_non_nullable
              as TaskStatus,
      tasks: null == tasks
          ? _self._tasks
          : tasks // ignore: cast_nullable_to_non_nullable
              as List<TaskModel>,
      errorMassage: freezed == errorMassage
          ? _self.errorMassage
          : errorMassage // ignore: cast_nullable_to_non_nullable
              as String?,
      activeFilter: null == activeFilter
          ? _self.activeFilter
          : activeFilter // ignore: cast_nullable_to_non_nullable
              as FilterType,
      filteredTasks: null == filteredTasks
          ? _self._filteredTasks
          : filteredTasks // ignore: cast_nullable_to_non_nullable
              as List<TaskModel>,
    ));
  }
}

// dart format on
