import 'package:flutter_bloc/flutter_bloc.dart';

import 'date_select_radio_cubit.dart';

class ThirdStepCubit extends Cubit<DateSelectType> {
  ThirdStepCubit()
      : super(
          DateSelectType.allDays,
        );

  void setDateSelect(DateSelectType dateSelectType) {
    emit(dateSelectType);
  }
}
