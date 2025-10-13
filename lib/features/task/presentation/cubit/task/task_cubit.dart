import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todoapp/features/task/model/task_model/task_model.dart';
import 'package:todoapp/features/task/model/update_task/update_task_request/update_task_request.dart';
import 'package:todoapp/features/task/presentation/cubit/task/task_state.dart';

import '../../../data/repo/tasks_repo.dart';
import '../../../model/add_task/add_task_request/add_task_request.dart';
import '../../../model/add_task/add_task_response/add_task_response_model.dart';

class TaskCubit extends Cubit<TaskState> {
  TaskCubit(this.repo) : super(const TaskState());
  final TasksRepo repo;

  Future<void> getTasks() async {
    emit(state.copyWith(taskStatus: TaskStatus.loading));
    try {
      List<TaskModel> tasksResponse = await repo.getTasks();
      final List<TaskModel> filteredTasks =
          _applyTypeFilter(tasksResponse, state.activeFilter);
      final Map<String, List<TaskModel>> groupedTasksByTaskGroup =
          groupTasksByTaskGroup(tasksResponse);

      emit(state.copyWith(
        groupedTasks: groupedTasksByTaskGroup,
        taskStatus: TaskStatus.success,
        tasks: tasksResponse,
        filteredTasks: filteredTasks,
        errorMassage: '', // Clear previous errors on success
      ));
    } catch (e) {
      emit(state.copyWith(
        taskStatus: TaskStatus.failure,
        errorMassage: e.toString(),
      ));
    }
  }

  Future<void> createTask({required AddTaskRequestModel addTaskRequestModel}) async {
    emit(state.copyWith(taskStatus: TaskStatus.loading)); // Set loading status
    try {
      final AddTaskResponseModel addResponse =
          await repo.addTasks(addTaskRequestModel);
      final TaskModel newTask = addResponse.task;
      final String message = addResponse.message;
      final List<TaskModel> updatedTasks = [newTask, ...state.tasks];
      final List<TaskModel> filteredTasks =
          _applyTypeFilter(updatedTasks, state.activeFilter);
      emit(state.copyWith(
        tasks: updatedTasks,
        // Use 'message' for success feedback, not 'errorMassage'
        // Let's assume you have a 'successMessage' field in your state.
        // successMessage: message,
        taskStatus: TaskStatus.success,
        filteredTasks: filteredTasks,
        errorMassage: '', // Clear previous errors
      ));
    } catch (e) {
      emit(state.copyWith(
        taskStatus: TaskStatus.failure,
        errorMassage: e.toString(),
      ));
    }
  }

  Future<void> editTask(String id, UpdateTaskRequestModel request) async {
    emit(state.copyWith(taskStatus: TaskStatus.loading)); // Set loading status
    try {
      await repo.editTasks(id, request);
      await getTasks();
    } catch (e) {
      emit(state.copyWith(
        taskStatus: TaskStatus.failure,
        errorMassage: e.toString(),
      ));
    }
  }

  Future<void> deleteTask(String id) async {
    emit(state.copyWith(taskStatus: TaskStatus.loading));
    try {
      await repo.deleteTasks(id);
      await getTasks();
    } catch (e) {
      emit(state.copyWith(
        taskStatus: TaskStatus.failure,
        errorMassage: e.toString(),
      ));
    }
  }

  void changeStatus(String id) async {
    emit(state.copyWith(taskStatus: TaskStatus.loading));
    try {
      await repo.changeStatus(id);
      await getTasks();
    } catch (e) {
      emit(state.copyWith(
        taskStatus: TaskStatus.failure,
        errorMassage: e.toString(),
      ));
    }
  }

  void changeTypeFilter(FilterType newFilter) {
    emit(state.copyWith(activeFilter: newFilter));
    _updateFilteredList();
  }

  void changeDateFilter(DateTime selectedDate) {
    emit(state.copyWith(activeDateFilter: selectedDate));
    _updateFilteredList();
  }

  // دالة الفلترة الشاملة والخاصة
  void _updateFilteredList() {
    List<TaskModel> filteredList = List.from(state.tasks);

    // 1. تطبيق فلتر النوع
    filteredList = _applyTypeFilter(filteredList, state.activeFilter);

    // 2. تطبيق فلتر التاريخ
    if (state.activeDateFilter != null) {
      filteredList = _applyDateFilter(filteredList, state.activeDateFilter!);
    }

    emit(state.copyWith(filteredTasks: filteredList));
  }

  List<TaskModel> _applyTypeFilter(List<TaskModel> tasks, FilterType filter) {
    if (filter == FilterType.all) {
      return tasks;
    }
    return tasks.where((task) => task.type == filter.toValue()).toList();
  }

  List<TaskModel> _applyDateFilter(List<TaskModel> tasks, DateTime selectedDate) {
    return tasks.where((task) {
      if (task.startDate == null || task.startDate.isEmpty) {
        return false;
      }
      try {
        final DateTime taskDate = DateTime.parse(task.startDate);
        return taskDate.year == selectedDate.year &&
            taskDate.month == selectedDate.month &&
            taskDate.day == selectedDate.day;
      } catch (e) {
        print("Could not parse date: ${task.startDate}. Error: $e");
        return false;
      }
    }).toList();
  }

  Map<String, List<TaskModel>> groupTasksByTaskGroup(List<TaskModel> tasks) {
    emit(state.copyWith(taskStatus: TaskStatus.loading));
    final Map<String, List<TaskModel>> groupedTasks = {};
    for (final TaskModel task in tasks) {
      final String taskGroup = task.taskGroup;
        if(groupedTasks.containsKey(taskGroup)){
          groupedTasks[taskGroup]!.add(task);
        }
        else{
          groupedTasks[taskGroup]=[task];
        }
     // groupedTasks[taskGroup] = [...?groupedTasks[taskGroup], task];
    }
    return groupedTasks;
  }

}
