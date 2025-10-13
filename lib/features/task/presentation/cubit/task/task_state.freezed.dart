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
  List<TaskModel> get filteredTasks;
  Map<String, List<TaskModel>> get groupedTasks;
  Map<String, List<TaskModel>> get groupedProject;
  FilterType get activeFilter;
  DateTime? get activeDateFilter;
  String get errorMassage;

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
            const DeepCollectionEquality()
                .equals(other.filteredTasks, filteredTasks) &&
            const DeepCollectionEquality()
                .equals(other.groupedTasks, groupedTasks) &&
            const DeepCollectionEquality()
                .equals(other.groupedProject, groupedProject) &&
            (identical(other.activeFilter, activeFilter) ||
                other.activeFilter == activeFilter) &&
            (identical(other.activeDateFilter, activeDateFilter) ||
                other.activeDateFilter == activeDateFilter) &&
            (identical(other.errorMassage, errorMassage) ||
                other.errorMassage == errorMassage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      taskStatus,
      const DeepCollectionEquality().hash(tasks),
      const DeepCollectionEquality().hash(filteredTasks),
      const DeepCollectionEquality().hash(groupedTasks),
      const DeepCollectionEquality().hash(groupedProject),
      activeFilter,
      activeDateFilter,
      errorMassage);

  @override
  String toString() {
    return 'TaskState(taskStatus: $taskStatus, tasks: $tasks, filteredTasks: $filteredTasks, groupedTasks: $groupedTasks, groupedProject: $groupedProject, activeFilter: $activeFilter, activeDateFilter: $activeDateFilter, errorMassage: $errorMassage)';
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
      List<TaskModel> filteredTasks,
      Map<String, List<TaskModel>> groupedTasks,
      Map<String, List<TaskModel>> groupedProject,
      FilterType activeFilter,
      DateTime? activeDateFilter,
      String errorMassage});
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
    Object? filteredTasks = null,
    Object? groupedTasks = null,
    Object? groupedProject = null,
    Object? activeFilter = null,
    Object? activeDateFilter = freezed,
    Object? errorMassage = null,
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
      filteredTasks: null == filteredTasks
          ? _self.filteredTasks
          : filteredTasks // ignore: cast_nullable_to_non_nullable
              as List<TaskModel>,
      groupedTasks: null == groupedTasks
          ? _self.groupedTasks
          : groupedTasks // ignore: cast_nullable_to_non_nullable
              as Map<String, List<TaskModel>>,
      groupedProject: null == groupedProject
          ? _self.groupedProject
          : groupedProject // ignore: cast_nullable_to_non_nullable
              as Map<String, List<TaskModel>>,
      activeFilter: null == activeFilter
          ? _self.activeFilter
          : activeFilter // ignore: cast_nullable_to_non_nullable
              as FilterType,
      activeDateFilter: freezed == activeDateFilter
          ? _self.activeDateFilter
          : activeDateFilter // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      errorMassage: null == errorMassage
          ? _self.errorMassage
          : errorMassage // ignore: cast_nullable_to_non_nullable
              as String,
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
            List<TaskModel> filteredTasks,
            Map<String, List<TaskModel>> groupedTasks,
            Map<String, List<TaskModel>> groupedProject,
            FilterType activeFilter,
            DateTime? activeDateFilter,
            String errorMassage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TaskState() when $default != null:
        return $default(
            _that.taskStatus,
            _that.tasks,
            _that.filteredTasks,
            _that.groupedTasks,
            _that.groupedProject,
            _that.activeFilter,
            _that.activeDateFilter,
            _that.errorMassage);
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
            List<TaskModel> filteredTasks,
            Map<String, List<TaskModel>> groupedTasks,
            Map<String, List<TaskModel>> groupedProject,
            FilterType activeFilter,
            DateTime? activeDateFilter,
            String errorMassage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TaskState():
        return $default(
            _that.taskStatus,
            _that.tasks,
            _that.filteredTasks,
            _that.groupedTasks,
            _that.groupedProject,
            _that.activeFilter,
            _that.activeDateFilter,
            _that.errorMassage);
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
            List<TaskModel> filteredTasks,
            Map<String, List<TaskModel>> groupedTasks,
            Map<String, List<TaskModel>> groupedProject,
            FilterType activeFilter,
            DateTime? activeDateFilter,
            String errorMassage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TaskState() when $default != null:
        return $default(
            _that.taskStatus,
            _that.tasks,
            _that.filteredTasks,
            _that.groupedTasks,
            _that.groupedProject,
            _that.activeFilter,
            _that.activeDateFilter,
            _that.errorMassage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _TaskState implements TaskState {
  const _TaskState(
      {this.taskStatus = TaskStatus.initial,
      final List<TaskModel> tasks = const [],
      final List<TaskModel> filteredTasks = const [],
      final Map<String, List<TaskModel>> groupedTasks = const {},
      final Map<String, List<TaskModel>> groupedProject = const {},
      this.activeFilter = FilterType.all,
      this.activeDateFilter,
      this.errorMassage = ''})
      : _tasks = tasks,
        _filteredTasks = filteredTasks,
        _groupedTasks = groupedTasks,
        _groupedProject = groupedProject;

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

  final List<TaskModel> _filteredTasks;
  @override
  @JsonKey()
  List<TaskModel> get filteredTasks {
    if (_filteredTasks is EqualUnmodifiableListView) return _filteredTasks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_filteredTasks);
  }

  final Map<String, List<TaskModel>> _groupedTasks;
  @override
  @JsonKey()
  Map<String, List<TaskModel>> get groupedTasks {
    if (_groupedTasks is EqualUnmodifiableMapView) return _groupedTasks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_groupedTasks);
  }

  final Map<String, List<TaskModel>> _groupedProject;
  @override
  @JsonKey()
  Map<String, List<TaskModel>> get groupedProject {
    if (_groupedProject is EqualUnmodifiableMapView) return _groupedProject;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_groupedProject);
  }

  @override
  @JsonKey()
  final FilterType activeFilter;
  @override
  final DateTime? activeDateFilter;
  @override
  @JsonKey()
  final String errorMassage;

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
            const DeepCollectionEquality()
                .equals(other._filteredTasks, _filteredTasks) &&
            const DeepCollectionEquality()
                .equals(other._groupedTasks, _groupedTasks) &&
            const DeepCollectionEquality()
                .equals(other._groupedProject, _groupedProject) &&
            (identical(other.activeFilter, activeFilter) ||
                other.activeFilter == activeFilter) &&
            (identical(other.activeDateFilter, activeDateFilter) ||
                other.activeDateFilter == activeDateFilter) &&
            (identical(other.errorMassage, errorMassage) ||
                other.errorMassage == errorMassage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      taskStatus,
      const DeepCollectionEquality().hash(_tasks),
      const DeepCollectionEquality().hash(_filteredTasks),
      const DeepCollectionEquality().hash(_groupedTasks),
      const DeepCollectionEquality().hash(_groupedProject),
      activeFilter,
      activeDateFilter,
      errorMassage);

  @override
  String toString() {
    return 'TaskState(taskStatus: $taskStatus, tasks: $tasks, filteredTasks: $filteredTasks, groupedTasks: $groupedTasks, groupedProject: $groupedProject, activeFilter: $activeFilter, activeDateFilter: $activeDateFilter, errorMassage: $errorMassage)';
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
      List<TaskModel> filteredTasks,
      Map<String, List<TaskModel>> groupedTasks,
      Map<String, List<TaskModel>> groupedProject,
      FilterType activeFilter,
      DateTime? activeDateFilter,
      String errorMassage});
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
    Object? filteredTasks = null,
    Object? groupedTasks = null,
    Object? groupedProject = null,
    Object? activeFilter = null,
    Object? activeDateFilter = freezed,
    Object? errorMassage = null,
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
      filteredTasks: null == filteredTasks
          ? _self._filteredTasks
          : filteredTasks // ignore: cast_nullable_to_non_nullable
              as List<TaskModel>,
      groupedTasks: null == groupedTasks
          ? _self._groupedTasks
          : groupedTasks // ignore: cast_nullable_to_non_nullable
              as Map<String, List<TaskModel>>,
      groupedProject: null == groupedProject
          ? _self._groupedProject
          : groupedProject // ignore: cast_nullable_to_non_nullable
              as Map<String, List<TaskModel>>,
      activeFilter: null == activeFilter
          ? _self.activeFilter
          : activeFilter // ignore: cast_nullable_to_non_nullable
              as FilterType,
      activeDateFilter: freezed == activeDateFilter
          ? _self.activeDateFilter
          : activeDateFilter // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      errorMassage: null == errorMassage
          ? _self.errorMassage
          : errorMassage // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
