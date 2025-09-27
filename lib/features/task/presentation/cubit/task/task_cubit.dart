import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todoapp/features/task/model/task_model/task_model.dart';
import 'package:todoapp/features/task/model/update_task/update_task_request/update_task_request.dart';
import 'package:todoapp/features/task/model/update_task/update_task_response/update_task_response.dart';
import 'package:todoapp/features/task/presentation/cubit/task/task_state.dart';

import '../../../data/repo/tasks_repo.dart';
import '../../../model/add_task/add_task_request/add_task_request.dart';
import '../../../model/add_task/add_task_response/add_task_response_model.dart';

class TaskCubit extends Cubit<TaskState> {
  TaskCubit(this.repo) : super(TaskState());
  final TasksRepo repo;

  Future<void> getTasks() async {
    emit(state.copyWith(taskStatus: TaskStatus.loading));
    try {
      List<TaskModel> tasksResponse = await repo.getTasks();
      final List<TaskModel> filteredTasks =
          applyFilter(tasksResponse, state.activeFilter);

      emit(state.copyWith(
          taskStatus: TaskStatus.success,
          tasks: tasksResponse,
          filteredTasks: filteredTasks));
    } catch (e) {
      emit(state.copyWith(
          errorMassage: e.toString(), taskStatus: TaskStatus.failure));
    }
  }

  Future<void> createTask(
      {required AddTaskRequestModel addTaskRequestModel}) async {
    try {
      emit(state.copyWith(taskStatus: TaskStatus.loading));
      final AddTaskResponseModel addResponse =
          await repo.addTasks(addTaskRequestModel);
      final TaskModel newTask = addResponse.task;
      final String message = addResponse.message;
      final List<TaskModel> updatedTasks = [newTask, ...state.tasks];
      final List<TaskModel> filteredTasks =
          applyFilter(updatedTasks, state.activeFilter);
      emit(state.copyWith(
          tasks: updatedTasks,
          errorMassage: message,
          taskStatus: TaskStatus.success,
          filteredTasks: filteredTasks));
    } catch (e) {
      emit(state.copyWith(
          taskStatus: TaskStatus.failure, errorMassage: e.toString()));
    }
  }

  Future<void> editTask(String id, UpdateTaskRequestModel request) async {
    try {
      emit(state.copyWith(taskStatus: TaskStatus.loading));
      final UpdateTaskResponseModel response =
          await repo.editTasks(id, request);
      final TaskModel updatedTask = response.task;
      final List<TaskModel> updatedTasks = List<TaskModel>.from(state.tasks);
      final int index = updatedTasks.indexWhere((task) => task.id == id);
      updatedTasks[index] = updatedTask;
      final List<TaskModel> filteredTasks =
          applyFilter(updatedTasks, state.activeFilter);
      emit(state.copyWith(
        tasks: updatedTasks,
        taskStatus: TaskStatus.success,
        filteredTasks: filteredTasks,
      ));
    } catch (e) {
      emit(state.copyWith(
          taskStatus: TaskStatus.failure, errorMassage: e.toString()));
    }
  }

  Future<void> deleteTask(String id) async {
    try {
      emit(state.copyWith(taskStatus: TaskStatus.loading));
      await repo.deleteTasks(id);
      getTasks();
      //emit(state.copyWith(taskStatus: TaskStatus.success,));
    } catch (e) {
      emit(state.copyWith(
          taskStatus: TaskStatus.failure, errorMassage: e.toString()));
    }
  }

  void changeFilter(FilterType newFilter) {
    final filteredList = applyFilter(state.tasks, newFilter);
    emit(state.copyWith(activeFilter: newFilter, filteredTasks: filteredList));
  }

  List<TaskModel> applyFilter(List<TaskModel> tasks, FilterType filter) {

    List<TaskModel> filteredList;

    switch (filter) {
      case FilterType.toDo:
        filteredList = tasks.where((task) => task.status == 'to do').toList();
        break;
      case FilterType.inProgress:
        filteredList =
            tasks.where((task) => task.status == 'In Progress').toList();
        break;
      case FilterType.done:
        filteredList = tasks.where((task) => task.status == 'Done').toList();
        break;
      default:
        filteredList = List.from(tasks);
        break;
    }
    return filteredList;
  }


}
