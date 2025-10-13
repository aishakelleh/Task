  import 'package:equatable/equatable.dart';
  import 'package:json_annotation/json_annotation.dart';

  part 'task_model.g.dart';

  @JsonSerializable()
  class TaskModel  {
    @JsonKey(name: '_id')
    final String id;
    final String taskGroup;
    final String projectName;
    final String descrition;
    final String createdAt;
    final String updatedAt;
    final String startDate;
    final String endDate;
    final String type;

    const TaskModel({
      required this.id,
      required this.taskGroup,
      required this.projectName,
      required this.descrition,
      required this.createdAt,
      required this.updatedAt,
      required this.startDate,
      required this.endDate,
      required this.type,
    });

    factory TaskModel.fromJson(Map<String, dynamic> json) =>
        _$TaskModelFromJson(json);

    Map<String, dynamic> toJson() => _$TaskModelToJson(this);


  }