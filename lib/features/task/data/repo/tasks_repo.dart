
import '../../model/add_task_response/add_task_response_model.dart';
import '../../model/task_model.dart';
  import '../../model/task_request/add_task_request.dart';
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
    Future<void> editTasks(int id,AddTaskRequestModel request) async{
       await apiService.updateTask(id,request);
    }
    Future<void> deleteTasks(int id) async{
       await apiService.deleteTask(id);
    }
  }