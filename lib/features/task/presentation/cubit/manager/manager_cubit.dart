
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'manager_state.dart';

  class ManagerCubit extends Cubit<ManagerState> {
  ManagerCubit() : super( ManagerState());

  PageController controller = PageController();

  void changePage(int newIndex){
  controller.jumpToPage(newIndex);
    emit(state.copyWith(pageIndex: newIndex));
  }
}