import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../injectable.dart';
import '../../domain/entities/user.dart';
import '../../domain/usescases/post_update_user_rules_by_id.dart';
import '../../domain/usescases/put_edit_user_info.dart';

part 'edit_user_info_event.dart';
part 'edit_user_info_state.dart';

@injectable
class EditUserInfoBloc extends Bloc<EditUserInfoEvent, EditUserInfoState> {
  EditUserInfoBloc(this.putEditUserInfo) : super(EditUserInfoInitial()) {
    on<PutEditUserInfoEvent>(
      (event, emit) async {
        emit(EditUserInfoLoading());
        final failureOrList = await putEditUserInfo!.getData(
          event.id,
          event.bio,
          event.email,
          event.fullName,
          event.phoneNumber,
          event.callAllowed,
          event.iAmOnSwappyFor,
          event.favoriteCars,
        );
        Failure? failureObj;
        late User userObj;
        failureOrList.fold(
          (failure) => failureObj = failure,
          (user) {
            failureObj = null;
            userObj = user;
          },
        );

        if (failureObj == null) {
          if (event.rules.isNotEmpty) {
            final failureOrResult =
                await postUpdateUserRulesById.updateUserRules(
              event.id,
              event.rules,
            );

            emit(
              failureOrResult.fold(
                (failure) => EditUserInfoError(
                  failure: failure,
                ),
                (result) => EditUserInfoLoaded(
                    user: userObj.copyWith(rule: event.rules)),
              ),
            );
          } else {
            emit(EditUserInfoLoaded(user: userObj));
          }
        } else {
          emit(
            EditUserInfoError(
              failure: failureObj!,
            ),
          );
        }
      },
    );
  }

  final PutEditUserInfo? putEditUserInfo;
  final PostUpdateUserRulesById postUpdateUserRulesById =
      getIt.get<PostUpdateUserRulesById>();
}
