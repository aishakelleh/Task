// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_task_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateTaskRequestModel _$UpdateTaskRequestModelFromJson(
        Map<String, dynamic> json) =>
    UpdateTaskRequestModel(
      taskGroup: json['taskGroup'] as String,
      projectName: json['projectName'] as String,
      descrition: json['descrition'] as String,
      startDate: json['startDate'] == null
          ? null
          : DateTime.parse(json['startDate'] as String),
      endDate: json['endDate'] == null
          ? null
          : DateTime.parse(json['endDate'] as String),
    );

Map<String, dynamic> _$UpdateTaskRequestModelToJson(
        UpdateTaskRequestModel instance) =>
    <String, dynamic>{
      'taskGroup': instance.taskGroup,
      'projectName': instance.projectName,
      'descrition': instance.descrition,
      'startDate': instance.startDate?.toIso8601String(),
      'endDate': instance.endDate?.toIso8601String(),
    };
