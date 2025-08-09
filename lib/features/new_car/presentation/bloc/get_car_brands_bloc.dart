import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/car_brand.dart';
import '../../domain/usescases/get_car_brands.dart';

part 'get_car_brands_event.dart';
part 'get_car_brands_state.dart';

@injectable
class GetCarBrandsBloc extends Bloc<GetCarBrandsEvent, GetCarBrandsState> {
  GetCarBrandsBloc(
    this.getCarBrands,
  ) : super(GetCarBrandsInitial()) {
    on<GetCarBrandsListEvent>(
      (event, emit) async {
        emit(GetCarBrandsLoading());
        final failureOrList = await getCarBrands!.getData();
        emit(
          failureOrList.fold(
            (failure) => GetCarBrandsError(failure: failure),
            (carBrands) => GetCarBrandsLoaded(carBrnads: carBrands),
          ),
        );
      },
    );
  }

  final GetCarBrands? getCarBrands;
}
