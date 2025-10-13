// lib/features/task/presentation/cubit/task/task_state.dart

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../model/task_model/task_model.dart';

part 'task_state.freezed.dart';

enum TaskStatus { initial, loading, success, failure }

enum FilterType {
  all,
  toDo,
  inProgress,
  done;

  // دالة مساعدة لتحويل النوع إلى النص المتوقع في الموديل
  String toValue() {
    switch (this) {
      case FilterType.toDo:
        return 'to do';
      case FilterType.inProgress:
        return 'progress';
      case FilterType.done:
        return 'done';
      default:
        return '';
    }
  }
}

@freezed
abstract class TaskState with _$TaskState {
  const factory TaskState({
    @Default(TaskStatus.initial) TaskStatus taskStatus,
    @Default([]) List<TaskModel> tasks,
    @Default([]) List<TaskModel> filteredTasks,
    @Default({})Map<String,List<TaskModel>> groupedTasks,
    @Default({})Map<String,List<TaskModel>> groupedProject,
    @Default(FilterType.all) FilterType activeFilter,
    DateTime? activeDateFilter,
    @Default('') String errorMassage,

  }) = _TaskState;
}
