// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_task_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddTaskRequestModel _$AddTaskRequestModelFromJson(Map<String, dynamic> json) =>
    AddTaskRequestModel(
      taskGroup: json['taskGroup'] as String,
      projectName: json['projectName'] as String,
      descrition: json['descrition'] as String,
      startDate: json['startDate'] as String,
      endDate: json['endDate'] as String,
    );

Map<String, dynamic> _$AddTaskRequestModelToJson(
        AddTaskRequestModel instance) =>
    <String, dynamic>{
      'taskGroup': instance.taskGroup,
      'projectName': instance.projectName,
      'descrition': instance.descrition,
      'startDate': instance.startDate,
      'endDate': instance.endDate,
    };
