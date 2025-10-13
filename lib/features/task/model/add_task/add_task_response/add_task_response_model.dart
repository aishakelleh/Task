import 'package:json_annotation/json_annotation.dart';

import '../../task_model/task_model.dart';

part 'add_task_response_model.g.dart';
@JsonSerializable()
class  AddTaskResponseModel {
  final String message;

  @JsonKey(name: 'todo')
  final TaskModel task;

  AddTaskResponseModel({
    required this.message,
    required this.task,
  });

  factory AddTaskResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AddTaskResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$AddTaskResponseModelToJson(this);
}
