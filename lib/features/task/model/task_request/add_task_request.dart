import 'package:json_annotation/json_annotation.dart';

part 'add_task_request.g.dart';

@JsonSerializable()
class AddTaskRequestModel {
  final String taskGroup;
  final String projectName;
  final String descrition;
  final DateTime? startDate;
  final DateTime? endDate;

  const AddTaskRequestModel({
    required this.taskGroup,
    required this.projectName,
    required this.descrition,
    this.startDate,
    this.endDate,
  });
  factory AddTaskRequestModel.fromJson(Map<String, dynamic> json) =>
      _$AddTaskRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$AddTaskRequestModelToJson(this);
}
