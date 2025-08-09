import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../domain/usescases/get_my_ads_list.dart';

part 'my_ads_list_event.dart';
part 'my_ads_list_state.dart';

@injectable
class MyAdsListBloc extends Bloc<MyAdsListEvent, MyAdsListState> {
  MyAdsListBloc(
    this.getMyAdsList,
  ) : super(MyAdsListInitial()) {
    on<GetMyAdsListEvent>(
      (event, emit) async {
        emit(MyAdsListLoading());
        final failureOrList = await getMyAdsList!.getData(event.userId);
        emit(
          failureOrList.fold(
            (failure) => MyAdsListError(failure: failure),
            (myAdsListResult) => MyAdsListLoaded(myAdsList: myAdsListResult),
          ),
        );
      },
    );
  }

  final GetMyAdsList? getMyAdsList;
}
