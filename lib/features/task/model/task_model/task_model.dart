// import 'package:equatable/equatable.dart';
// import 'package:json_annotation/json_annotation.dart';
//
// part 'task_model.g.dart';
//
// @JsonSerializable()
// class TaskModel  {
//   @JsonKey(name: '_id')
//   final String id;
//   final String taskGroup;
//   final String projectName;
//   final String descrition;
//   final String createdAt;
//   final String updatedAt;
//   final String startDate;
//   final String endDate;
//   final String type;
//
//   const TaskModel({
//     required this.id,
//     required this.taskGroup,
//     required this.projectName,
//     required this.descrition,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.startDate,
//     required this.endDate,
//     required this.type,
//   });
//
//   factory TaskModel.fromJson(Map<String, dynamic> json) =>
//       _$TaskModelFromJson(json);
//
//   Map<String, dynamic> toJson() => _$TaskModelToJson(this);
//
//
// }
import 'package:intl/intl.dart'; // <-- أضف هذه المكتبة
import 'package:json_annotation/json_annotation.dart';

part 'task_model.g.dart';

@JsonSerializable()
class TaskModel {
  @JsonKey(name: '_id')
  final String id;
  final String taskGroup;
  final String projectName;
  final String descrition;
  final String createdAt;
  final String updatedAt;
  final String startDate;
  final String endDate;
  @JsonKey(name: 'type')
  final String statusValue;

  const TaskModel({
    required this.id,
    required this.taskGroup,
    required this.projectName,
    required this.descrition,
    required this.createdAt,
    required this.updatedAt,
    required this.startDate,
    required this.endDate,
    required this.statusValue,
  });

  String get status => statusValue;
  String get type => taskGroup;
  String get time {
    try {
      final dateTime = DateTime.parse(startDate);
      return DateFormat.jm().format(dateTime);
    } catch (e) {
      return "N/A";
    }
  }

  factory TaskModel.fromJson(Map<String, dynamic> json) =>
      _$TaskModelFromJson(json);

  Map<String, dynamic> toJson() => _$TaskModelToJson(this);
}
