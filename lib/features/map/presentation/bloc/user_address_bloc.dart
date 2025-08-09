import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/geocode_result.dart';
import '../../domain/usescases/get_address_by_lat_and_long.dart';

part 'user_address_event.dart';
part 'user_address_state.dart';

@injectable
class UserAddressBloc extends Bloc<UserAddressEvent, UserAddressState> {
  final GetAddressByLatAndLong? getAddressByLatAndLong;
  UserAddressBloc(
    this.getAddressByLatAndLong,
  ) : super(UserAddressInitial()) {
    on<GetAddressByLatAndLongEvent>(
      (event, emit) async {
        emit(UserAddressLoading());
        final failureOrList =
            await getAddressByLatAndLong!.getData(event.lat, event.long);
        emit(
          failureOrList.fold(
            (failure) => UserAddressError(failure: failure),
            (userAddress) => UserAddressLoaded(userAddress: userAddress),
          ),
        );
      },
    );
  }
}
