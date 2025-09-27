// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TaskModel _$TaskModelFromJson(Map<String, dynamic> json) => TaskModel(
      id: json['_id'] as String,
      taskGroup: json['taskGroup'] as String,
      projectName: json['projectName'] as String,
      descrition: json['descrition'] as String,
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
      startDate: json['startDate'] as String,
      endDate: json['endDate'] as String,
      statusValue: json['type'] as String,
    );

Map<String, dynamic> _$TaskModelToJson(TaskModel instance) => <String, dynamic>{
      '_id': instance.id,
      'taskGroup': instance.taskGroup,
      'projectName': instance.projectName,
      'descrition': instance.descrition,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'startDate': instance.startDate,
      'endDate': instance.endDate,
      'type': instance.statusValue,
    };
