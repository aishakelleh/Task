
import 'package:freezed_annotation/freezed_annotation.dart';

part 'date_time_state.freezed.dart';

@freezed
abstract class DateTimeState with _$DateTimeState{
  factory DateTimeState({
     DateTime? selectStartDate,
    DateTime? selectEndDate,
     DateTime?initialSelectedDate,
  })=_DateTimeState;
}
