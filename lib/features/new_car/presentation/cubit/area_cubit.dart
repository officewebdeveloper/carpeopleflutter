import 'package:bloc/bloc.dart';

import '../../domain/entities/area.dart';

class AreaCubit extends Cubit<Area?> {
  AreaCubit() : super(null);

  void setSelectedItem(Area? area) {
    emit(area);
  }
}
