import 'package:json_annotation/json_annotation.dart';

part 'add_task_request.g.dart';

@JsonSerializable()
class AddTaskRequestModel {
  final String taskGroup;
  final String projectName;
  final String descrition;
  final String startDate;
  final String endDate;

  const AddTaskRequestModel({
    required this.taskGroup,
    required this.projectName,
    required this.descrition,
    required this.startDate,
    required this.endDate
  });
  factory AddTaskRequestModel.fromJson(Map<String, dynamic> json) =>
      _$AddTaskRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$AddTaskRequestModelToJson(this);
}
