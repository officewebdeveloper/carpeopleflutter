import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../profile/domain/entities/user.dart';
import '../../domain/usescases/post_complete_user_signup.dart';

part 'complete_user_signup_event.dart';
part 'complete_user_signup_state.dart';

@injectable
class CompleteUserSignupBloc
    extends Bloc<CompleteUserSignupEvent, CompleteUserSignupState> {
  CompleteUserSignupBloc(this.postCompleteUserSignup)
      : super(CompleteUserSignupInitial()) {
    on<PostCompleteUserSignUpEvent>(
      (event, emit) async {
        emit(CompleteUserSignupLoading());
        final failureOrList = await postCompleteUserSignup!.getData(
          event.id,
          event.fullName,
          event.phoneNumber,
        );
        emit(
          failureOrList.fold(
            (failure) => CompleteUserSignupError(failure: failure),
            (user) => CompleteUserSignupLoaded(user: user),
          ),
        );
      },
    );
  }

  final PostCompleteUserSignup? postCompleteUserSignup;
}
