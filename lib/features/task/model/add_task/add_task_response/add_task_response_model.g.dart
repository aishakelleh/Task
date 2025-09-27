// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_task_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddTaskResponseModel _$AddTaskResponseModelFromJson(
        Map<String, dynamic> json) =>
    AddTaskResponseModel(
      message: json['message'] as String,
      task: TaskModel.fromJson(json['todo'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AddTaskResponseModelToJson(
        AddTaskResponseModel instance) =>
    <String, dynamic>{
      'message': instance.message,
      'todo': instance.task,
    };
