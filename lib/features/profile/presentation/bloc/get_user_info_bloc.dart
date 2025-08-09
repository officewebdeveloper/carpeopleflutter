import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/user.dart';
import '../../domain/usescases/get_user_info_by_id.dart';

part 'get_user_info_event.dart';
part 'get_user_info_state.dart';

@injectable
class GetUserInfoBloc extends Bloc<GetUserInfoEvent, GetUserInfoState> {
  GetUserInfoBloc(
    this.getUserInfoById,
  ) : super(GetUserInfoInitial()) {
    on<GetUserInfoByIdEvent>(
      (event, emit) async {
        emit(GetUserInfoLoading());
        final failureOrList = await getUserInfoById!.getData(
          event.id,
        );
        emit(
          failureOrList.fold(
            (failure) => GetUserInfoError(failure: failure),
            (user) => GetUserInfoLoaded(user: user),
          ),
        );
      },
    );

    on<GetUserInfoLoadingEvent>(
      (event, emit) {
        emit(GetUserInfoLoading());
      },
    );
  }

  final GetUserInfoById? getUserInfoById;
}
