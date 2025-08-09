import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/enums/comment_type.dart';
import '../../../../core/error/failures.dart';
import '../../../../injectable.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../domain/entities/comment.dart';
import '../../domain/usescases/get_comments_by_id.dart';
import '../../domain/usescases/get_user_ads_list_by_id.dart';

part 'user_ads_list_event.dart';
part 'user_ads_list_state.dart';

@injectable
class UserAdsListBloc extends Bloc<UserAdsListEvent, UserAdsListState> {
  UserAdsListBloc(
    this.getUserAdsListById,
  ) : super(UserAdsListInitial()) {
    on<GetUserAdsListEvent>(
      (event, emit) async {
        emit(UserAdsListLoading());
        final failureOrList = await getUserAdsListById!.getData(
          event.userId,
          event.adId,
        );
        Failure? failureObj;
        List<CarAd>? userAds;
        failureOrList.fold(
          (failure) => failureObj = failure,
          (myAdsListResult) => userAds = myAdsListResult,
        );
        if (userAds != null) {
          final failureOrResult = await getCommentsById.getComments(
            event.userId,
            CommentType.received,
          );

          emit(
            failureOrResult.fold(
              (failure) => UserAdsListError(failure: failure),
              (comments) => UserAdsListLoaded(
                myAdsList: userAds,
                comments: comments,
              ),
            ),
          );
        } else {
          emit(
            UserAdsListError(
              failure: failureObj,
            ),
          );
        }
      },
    );
  }

  final GetUserAdsListById? getUserAdsListById;
  final GetCommentsById getCommentsById = getIt.get<GetCommentsById>();
}
