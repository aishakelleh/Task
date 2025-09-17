import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../model/add_task_response/add_task_response_model.dart';
import '../../model/task_model.dart';
import '../../model/task_request/add_task_request.dart';

part 'api_service.g.dart';

@RestApi(baseUrl: "http://localhost:3000/api")
abstract class ApiService {
  factory ApiService(Dio dio, {String? baseUrl}) = _ApiService;

  @GET("/todo")
  Future<List<TaskModel>> getTasks();

  @POST("/todo")
  Future<AddTaskResponseModel> createTask(@Body() AddTaskRequestModel request );

@PUT("/todo/{id}")
  Future<TaskModel> updateTask (@Path("id") int id, @Body()AddTaskRequestModel request);

@DELETE("/todo/{id}")
  Future<void> deleteTask (@Path("id") int id);

}
