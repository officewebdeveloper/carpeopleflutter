import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../injectable.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../domain/usescases/get_my_ads_list.dart';

part 'my_ads_event.dart';
part 'my_ads_state.dart';

class MyAdsBloc extends Bloc<MyAdsEvent, MyAdsState> {
  MyAdsBloc() : super(MyAdsInitial()) {
    on<GetMyAdsEvent>(
      (event, emit) async {
        emit(MyAdsLoading());
        final failureOrList = await getMyAdsList!.getData(event.userId);
        emit(
          failureOrList.fold(
            (failure) => MyAdsError(failure: failure),
            (myAdsListResult) => MyAdsLoaded(myAdsList: myAdsListResult),
          ),
        );
      },
    );
  }

  final GetMyAdsList? getMyAdsList = getIt.get<GetMyAdsList>();
}
