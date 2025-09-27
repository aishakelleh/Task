import 'package:json_annotation/json_annotation.dart';

part 'update_task_request.g.dart';

@JsonSerializable()
class UpdateTaskRequestModel {
  final String taskGroup;
  final String projectName;
  final String descrition;
  final DateTime? startDate;
  final DateTime? endDate;

  const UpdateTaskRequestModel({
    required this.taskGroup,
    required this.projectName,
    required this.descrition,
    this.startDate,
    this.endDate
  });
  factory UpdateTaskRequestModel.fromJson(Map<String, dynamic> json) =>
      _$UpdateTaskRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateTaskRequestModelToJson(this);
}
