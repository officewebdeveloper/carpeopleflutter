import '../../features/nav_manager/domain/usescases/post_update_fcm_token_by_id.dart';
import '../../injectable.dart';

class HandleFcmToken {
  final String _userId;
  late PostUpdateFcmTokenById _postUpdateFcmTokenById;

  HandleFcmToken(this._userId) {
    _postUpdateFcmTokenById = getIt.get<PostUpdateFcmTokenById>();
  }

  Future<void> updateFcmToken(String? token) async {
    final failureOrResult = await _postUpdateFcmTokenById.updateFcmToken(
      _userId,
      token,
    );

    failureOrResult.fold(
      (failure) {
        // debugPrint("FcmToken Update Failure: " +
        //     (failure as ServerFailure).errorMessage);
      },
      (result) {
        // debugPrint("FcmToken Updated");
      },
    );
  }
}
