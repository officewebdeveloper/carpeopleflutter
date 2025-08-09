import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/enums/comment_type.dart';
import '../../../../core/error/failures.dart';
import '../../../../injectable.dart';
import '../../../profile/domain/entities/comment.dart';
import '../../../profile/domain/usescases/get_comments_by_id.dart';
import '../../domain/entities/ad_price.dart';
import '../../domain/usescases/get_ad_prices_by_id.dart';

part 'ad_prices_and_comments_event.dart';
part 'ad_prices_and_comments_state.dart';

@injectable
class AdPricesAndCommentsBloc
    extends Bloc<AdPricesAndCommentsEvent, AdPricesAndCommentsState> {
  final GetAdPricesById? getAdPricesById;
  final GetCommentsById getCommentsById = getIt.get<GetCommentsById>();

  AdPricesAndCommentsBloc(
    this.getAdPricesById,
  ) : super(AdPricesInitial()) {
    on<GetAdPricesAndCommentsEvent>((event, emit) async {
      emit(AdPricesLoading());
      final failureOrList = await getAdPricesById!.getAdPrice(
        event.adId,
        event.userId,
      );
      Failure? failureObj;
      List<AdPrice>? adPrices;
      failureOrList.fold(
        (failure) => failureObj = failure,
        (result) => adPrices = result,
      );

      if (adPrices != null) {
        final failureOrResult = await getCommentsById.getComments(
          event.commentsUserId,
          CommentType.received,
        );

        emit(
          failureOrResult.fold(
            (failure) => AdPricesError(
              failure: failure,
            ),
            (comments) => AdPricesAndCommentsLoaded(
              adPrices: adPrices!,
              comments: comments,
            ),
          ),
        );
      } else {
        emit(
          AdPricesError(
            failure: failureObj ?? const ServerFailure(""),
          ),
        );
      }
    });
  }
}
