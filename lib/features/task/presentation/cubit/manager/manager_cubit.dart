import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'manager_state.dart';

class ManagerCubit extends Cubit<ManagerState> {
  PageController controller = PageController();

  ManagerCubit():super(ManagerState());

  void changePage(int newIndex) {
    controller.jumpToPage(newIndex);
    emit(state.copyWith(pageIndex: newIndex));
  }
}
