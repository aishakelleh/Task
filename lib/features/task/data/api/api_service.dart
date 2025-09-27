import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:todoapp/features/task/model/update_task/update_task_request/update_task_request.dart';
import 'package:todoapp/features/task/model/update_task/update_task_response/update_task_response.dart';

import '../../model/add_task/add_task_request/add_task_request.dart';
import '../../model/add_task/add_task_response/add_task_response_model.dart';
import '../../model/task_model/task_model.dart';

part 'api_service.g.dart';

@RestApi()
abstract class ApiService {
  factory ApiService(Dio dio, {String? baseUrl}) = _ApiService;

  @GET("/todo")
  Future<List<TaskModel>>getTasks();

  @POST("/todo")
  Future<AddTaskResponseModel> createTask(@Body() AddTaskRequestModel request );

@PUT("/todo/{id}")
  Future<UpdateTaskResponseModel> updateTask (@Path("id") String id, @Body()UpdateTaskRequestModel request);

@DELETE("/todo/{id}")
  Future<void> deleteTask (@Path("id") String id);

}
