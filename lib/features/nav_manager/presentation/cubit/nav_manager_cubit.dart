import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'nav_manager_state.dart';

class NavManagerCubit extends Cubit<NavManagerState> {
  NavManagerCubit() : super(NavManagerState(indexValue: 0));

  void changePage(
    int index,
  ) {
    emit(NavManagerState(
      indexValue: index,
    ));
  }
}
