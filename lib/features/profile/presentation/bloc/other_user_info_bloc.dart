import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/user.dart';
import '../../domain/usescases/get_user_info_by_id.dart';

part 'other_user_info_event.dart';
part 'other_user_info_state.dart';

@injectable
class OtherUserInfoBloc extends Bloc<OtherUserInfoEvent, OtherUserInfoState> {
  OtherUserInfoBloc(
    this.getUserInfoById,
  ) : super(OtherUserInfoInitial()) {
    on<OtherUserInfoByIdEvent>(
      (event, emit) async {
        emit(OtherUserInfoLoading());
        final failureOrList = await getUserInfoById!.getData(
          event.id,
        );
        emit(
          failureOrList.fold(
            (failure) => OtherUserInfoError(failure: failure),
            (user) => OtherUserInfoLoaded(user: user),
          ),
        );
      },
    );
  }

  final GetUserInfoById? getUserInfoById;
}
