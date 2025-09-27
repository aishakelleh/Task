import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../model/task_model/task_model.dart';
part 'task_state.freezed.dart';
@freezed
abstract class TaskState with _$TaskState {
  factory TaskState({
    @Default(TaskStatus.initial) TaskStatus taskStatus,
    @Default([])List<TaskModel>tasks,
     String?errorMassage,
    @Default(FilterType.all) FilterType activeFilter,
    @Default([])List<TaskModel> filteredTasks,
  })=_TaskState;
}
enum TaskStatus { initial, loading, success, failure }
enum FilterType {all,toDo,inProgress,done}