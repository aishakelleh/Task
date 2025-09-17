
import 'package:freezed_annotation/freezed_annotation.dart';
part 'manager_state.freezed.dart';

@freezed
abstract class ManagerState with _$ManagerState{
   factory ManagerState({
    @Default(0) int pageIndex
  })=_ManagerState;
}