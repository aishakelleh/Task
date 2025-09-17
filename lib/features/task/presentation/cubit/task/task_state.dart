import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../model/task_model.dart';
part 'task_state.freezed.dart';
@freezed
abstract class TaskState with _$TaskState {
  factory TaskState({
    @Default(TaskStatus.initial) TaskStatus taskStatus,
    @Default([])List<TaskModel>tasks,
     String?errorMassage,

  })=_TaskState;
}
enum TaskStatus { initial, loading, success, failure }