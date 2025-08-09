import 'package:bloc/bloc.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/util/firebase_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../injectable.dart';
import '../../../notifications/domain/usescases/get_notifications_by_id.dart';

class NotificationsCubit extends Cubit<bool> {
  NotificationsCubit() : super(false);

  final GetNotificationsById? getNotificationsById =
      getIt.get<GetNotificationsById>();

  void setStatus(
    bool status,
  ) {
    emit(false);
  }

  void updateStatus() async {
    if (FirebaseUtil.isLoggedIn()) {
      final failureOrList = await getNotificationsById!.getNotifications(
        controller.getUserId,
        "DESC",
        null,
        AppConsts.smallItemsPaginationSize,
      );

      emit(failureOrList.fold((failure) => false, (notifications) {
        for (var notification in notifications) {
          if (notification.status == 0) {
            return true;
          }
        }
        return false;
      }));
    }
  }
}
