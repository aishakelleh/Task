

import 'package:todoapp/features/task/model/update_task/update_task_request/update_task_request.dart';
import 'package:todoapp/features/task/model/update_task/update_task_response/update_task_response.dart';

import '../../model/add_task/add_task_request/add_task_request.dart';
import '../../model/add_task/add_task_response/add_task_response_model.dart';
import '../../model/task_model/task_model.dart';
import '../api/api_service.dart';

  class TasksRepo {
    final ApiService apiService;

    TasksRepo({required this.apiService});
    Future<List<TaskModel>> getTasks() async{
      return await apiService.getTasks();
    }
    Future< AddTaskResponseModel> addTasks( AddTaskRequestModel addTaskModel) async{
      return await apiService.createTask(addTaskModel);
    }
    Future<UpdateTaskResponseModel> editTasks(String id,UpdateTaskRequestModel request) async{
     return  await apiService.updateTask(id,request);
    }
    Future<void> deleteTasks(String id) async{
       await apiService.deleteTask(id);
    }
  }
