import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/enums/delete_source.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../injectable.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../domain/usescases/delete_ad_by_ad_id.dart';
import '../../domain/usescases/get_my_ads_list.dart';
import '../../domain/usescases/hibernate_ad_by_id.dart';

part 'delete_ad_event.dart';
part 'delete_ad_state.dart';

@injectable
class DeleteAdBloc extends Bloc<DeleteAdEvent, DeleteAdState> {
  final GetMyAdsList? getMyAdsList = getIt.get<GetMyAdsList>();
  DeleteAdBloc(
    this.deleteAdByAdId,
    this.hibernateAdByAdId,
  ) : super(DeleteAdInitial()) {
    on<PostDeleteAdEvent>(
      (event, emit) async {
        emit(DeleteAdLoading());
        final failureOrList = await deleteAdByAdId!.getData(event.adId);
        Failure? getFailure;
        failureOrList.fold(
          (failure) => getFailure = failure,
          (deleteAdResult) {},
        );
        if (getFailure != null) {
          emit(DeleteAdError(
            errorMessage: AppUtil.mapFailureToMessageError(
              event.locale!,
              getFailure!,
            ),
            source: event.source,
          ));
        } else {
          final failureOrList =
              await getMyAdsList!.getData(controller.getUserId);
          emit(
            failureOrList.fold(
              (failure) => DeleteAdError(
                errorMessage: AppUtil.mapFailureToMessageError(
                  event.locale!,
                  getFailure!,
                ),
                source: event.source,
              ),
              (myAdsListResult) {
                return DeleteAdLoaded(
                  deleteResult: "OK",
                  source: event.source,
                  myAdsList: myAdsListResult,
                );
              },
            ),
          );
        }
      },
    );

    on<PutHibernateAdEvent>(
      (event, emit) async {
        emit(DeleteAdLoading());
        final failureOrList =
            await hibernateAdByAdId!.getData(event.adId, event.type);
        emit(
          failureOrList.fold(
            (failure) => HibernateAdError(
                errorMessage:
                    AppUtil.mapFailureToMessageError(event.locale!, failure)),
            (deleteAdResult) => HibernateAdLoaded(isHibernated: event.type),
          ),
        );
      },
    );
  }

  final DeleteAdByAdId? deleteAdByAdId;
  final HibernateAdByAdId? hibernateAdByAdId;
}
