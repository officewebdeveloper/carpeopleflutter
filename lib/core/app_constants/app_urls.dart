import 'package:swappy/core/util/get_storage_controller.dart';

import '../models/app_environment.dart';

class AppUrls {
  static String baseUrl = "https://api.carpeople.se/api/v1.0";
  static String cdnUrl = "https://cdn.carpeople.se";

  // CREDIT CARDS
  static String addCardUrl(String userId) {
    return "$baseUrl/creditCards/save/$userId";
  }

  static String getCommentsUrl(String userId) {
    return "$baseUrl/users/rate/received/$userId";
  }

  static String getReceivedCommentsPaginatedUrl(
    String userId,
    String? lastItemTime,
    int limit,
  ) {
    var lastItem = lastItemTime != null ? "&lastSeenId=$lastItemTime" : "";
    return "$baseUrl/users/rate/receivedPaginated?direction=DESC&id=$userId$lastItem&limit=$limit";
  }

  static String bookmarkCarUrl(String? adId, String userId) =>
      '$baseUrl/ads/bookmark/$adId/$userId';

  static String getAdUrl(String? myAdId, String? trackId, String userId) {
    return myAdId != null
        ? '$baseUrl/ads/$trackId?userAdId=$myAdId&userId=$userId'
        : '$baseUrl/ads/$trackId?userId=$userId';
  }

  static String homeAdsUrl(
    String userId,
    int sort,
    String adId,
    String direction,
    String? sortId,
    int limit,
  ) {
    final sId = sortId != null ? "&sortId=$sortId" : "";
    return '$baseUrl/swapps/homeAndSortPaginated?userId=$userId&direction=$direction$sId&type=$sort$adId&limit=$limit';
  }

  static String completeUserUrl(String id) => '$baseUrl/users/complete/$id';

  static String confirmOtpCodeUrl = '$baseUrl/users/otpCode';

  static String sendSmsCodeUrl = '$baseUrl/users/smsCode';

  static String deleteAdUrl(String? adId) => '$baseUrl/ads/$adId';

  static String hibernateAdUrl(String? adId, bool type) =>
      '$baseUrl/swapps/hibernate?id=$adId&type=$type';

  static String myAdsListUrl(String? userId) => '$baseUrl/ads/user/$userId';

  static String carBrandsUrl = '$baseUrl/cars/brands';

  static String carModelsUrl(String? id) => '$baseUrl/cars/models/$id';

  static String checkFilesUrl(String trackId) =>
      '$baseUrl/ads/checkFiles/$trackId';

  static String sendAboutCarUrl(String trackId) =>
      '$baseUrl/ads/aboutCar/$trackId';

  static String sendAvailabilityDatesUrl(String trackId) =>
      '$baseUrl/ads/availabilityDate/$trackId';

  static String sendCarDetailsUrl(String trackId) =>
      '$baseUrl/ads/carDetails/$trackId';

  static String sendSwapDetailUrl(String trackId) =>
      '$baseUrl/ads/swapDetails/$trackId';

  static String startCreatingAdUrl(String uid) => '$baseUrl/ads/start/$uid';

  static String uploadFileUrl(String trackId) =>
      "$baseUrl/ads/uploadFile/$trackId";

  static String getBookmarkedAdsUrl(
    String userId,
    String direction,
    int limit,
    String? sinceTimestamp,
  ) {
    final timestamp =
        sinceTimestamp != null ? "&sinceTimeStamp=$sinceTimestamp" : "";
    return '$baseUrl/ads/bookmark/$userId?direction=$direction$timestamp&limit=$limit';
  }

  static String editUserUrl(String id) => '$baseUrl/users/update/$id';

  static String updateUserRulesUrl(String userId) =>
      '$baseUrl/users/rules/$userId';

  static String getUserUrl(String? id) => '$baseUrl/users/$id';

  static String updateUserImageUrl(String id) =>
      "$baseUrl/users/updateImage/$id";

  static String uploadUserLicenseUrl(String id) =>
      "$baseUrl/users/updateLicense/$id";

  static String otherUserAdsUrl(String adId, String? userId) {
    return adId.isEmpty
        ? '$baseUrl/ads/user/$userId?other=true'
        : '$baseUrl/swapps/user/$userId/$adId';
  }

  static String faqsUrl = '$baseUrl/faqs';
  static String faqsPaginatedUrl(int lastArrangeId, int limit) {
    return '$baseUrl/faqs/paginated?direction=ASC&sinceArrangeId=$lastArrangeId&limit=$limit';
  }

  static String cancelSwapRequestUrl(String? swapId) =>
      "$baseUrl/swapps/delete/$swapId";

  static String confirmSwapRequestUrl(String? swapId, bool isAccepted) =>
      '$baseUrl/swapps/confirmation/$swapId?isAccepted=$isAccepted';

  static String getSwapRequestsUrl(
    String userId,
    String direction,
    int limit,
    String? sinceTimestamp,
  ) {
    final timestamp =
        sinceTimestamp != null ? "&sinceTimeStamp=$sinceTimestamp" : "";
    return '$baseUrl/swapps/userRequest/$userId?direction=$direction$timestamp&limit=$limit';
  }

  static String sendSwapRequestUrl(String userId) =>
      '$baseUrl/swapps/start/$userId';

  static String getSwapLiveUrl(
    String? userId,
    String direction,
    int limit,
    String? sinceTimestamp,
  ) {
    final timestamp =
        sinceTimestamp != null ? "&sinceTimeStamp=$sinceTimestamp" : "";
    return '$baseUrl/swapps/livePaginated/$userId?direction=$direction$timestamp&limit=$limit';
  }

  static String cancelChangeLocationUrl(String? swapLocationId) =>
      "$baseUrl/swapplocations/delete/$swapLocationId";

  static String get sendChangeLocationUrl => "$baseUrl/swapplocations/request";

  static String confirmChangeLocationRequest(
    bool confirmation,
    String? swapLocationId,
  ) =>
      "$baseUrl/swapplocations/confirmation?confirmation=$confirmation&swapLocationId=$swapLocationId";

  static String geoLocationUrl(
    String lat,
    String long,
    String abIsAb,
  ) =>
      'https://maps.googleapis.com/maps/api/geocode/json?latlng=$lat,$long&location_type=ROOFTOP|RANGE_INTERPOLATED|GEOMETRIC_CENTER&result_type=street_address|route|intersection|political|country|administrative_area_level_1|administrative_area_level_2|administrative_area_level_3|administrative_area_level_4|administrative_area_level_5|colloquial_area|locality|sublocality|neighborhood|premise|subpremise|postal_code|natural_feature|airport|park|point_of_interest&language=en&key=$abIsAb';

  static String deleteFileUrl(String? trackId, int kind) =>
      '$baseUrl/ads/deleteFile/$trackId?kind=$kind';

  static String getSentCommentsUrl(String userId) {
    return "$baseUrl/users/rate/sended/$userId";
  }

  static String updateCarConditionUrl(String adId) {
    return "$baseUrl/ads/carCondition/$adId";
  }

  static String getCardsUrl(
    String userId,
    String direction,
    int limit,
    String? sinceTimestamp,
  ) {
    final timestamp =
        sinceTimestamp != null ? "&sinceTimeStamp=$sinceTimestamp" : "";
    return "$baseUrl/creditCards/$userId?direction=$direction$timestamp&limit=$limit";
  }

  static String editCardUrl(String userId, String cardId) {
    return "$baseUrl/creditCards/update/$userId/$cardId";
  }

  static String deleteCardUrl(String cardId) {
    return "$baseUrl/creditCards/$cardId";
  }

  // Swap
  static String getSwapHistory(
    String userId,
    String direction,
    int limit,
    String? sinceTimestamp,
    bool? needComment,
  ) {
    final timestamp =
        sinceTimestamp != null ? "&sinceTimeStamp=$sinceTimestamp" : "";
    final getNeedComment = needComment != null ? "&need_comment=1" : "";
    return "$baseUrl/swapps/swapHistoryPaginated/$userId?direction=$direction$timestamp$getNeedComment&limit=$limit";
  }

  static String calculateSwapUrl(String senderAdId, String receiverAdId) {
    return "$baseUrl/swapps/pre/$receiverAdId/$senderAdId";
  }

  static String sendExtendTimeRequestUrl(String userId) {
    return "$baseUrl/swapps/extendTimeRequest";
  }

  static String confirmExtendTimeUrl(
    String extendTimeId,
    String swapId,
  ) {
    return "$baseUrl/swapps/extendTimeConfirmation/$extendTimeId/$swapId/";
  }

  static String cancelExtendTimeUrl(String extendTimeId) {
    return "$baseUrl/swapps/cancel/$extendTimeId";
  }

  static String getMoreCarsUrl(String userId, String adId, int type) {
    return "$baseUrl/swapps/extraSorts/$userId/$adId?type=$type";
  }

  static String getAdPricesUrl(
    String adId,
    String userId,
  ) {
    return "$baseUrl/ads/$adId/myads/$userId";
  }

  static String swapPaymentUrl = "$baseUrl/swapps/payment";
  static String swapExtendPaymentUrl =
      "$baseUrl/swapps/extendTimeRequest/payment";
  static String swapTakeUrl = "$baseUrl/swapps/take";
  static String swapTakeBackUrl = "$baseUrl/swapps/takeBack";
  static String areasUrl = "$baseUrl/areas?pageSize=1000&sortBy=content";

  static String searchAdsUrl(
    String direction,
    int limit,
    String? sinceTimestamp,
  ) {
    final timestamp =
        sinceTimestamp != null ? "&sinceTimeStamp=$sinceTimestamp" : "";
    return "$baseUrl/ads/output/search?direction=$direction$timestamp&limit=$limit";
  }

  static String getSwapUrl(
    String swapId,
  ) {
    return "$baseUrl/swapps/$swapId";
  }

  static String createPaymentUrl = "$baseUrl/swapps/payment/start";
  static String createExtendPaymentUrl =
      "$baseUrl/swapps/extendTimeRequest/payment/start";

  static String rateAdUrl() {
    return "$baseUrl/users/rate";
  }

  static String updateFcmTokenUrl(String userId) {
    return "$baseUrl/users/updateFcmToken/$userId";
  }

  static String getNotificationsUrl(
    String userId,
    String direction,
    String? sinceTimestamp,
    int limit,
  ) {
    final timestamp =
        sinceTimestamp != null ? "&sinceTimeStamp=$sinceTimestamp" : "";
    return "$baseUrl/notifications/$userId?direction=$direction$timestamp&limit=$limit";
  }

  static String seenNotificationsUrl(String notificationId) {
    return "$baseUrl/notifications/read/$notificationId";
  }

  static String swapBusyDatesUrl(String senderAdId, String receiverAdId) {
    return "$baseUrl/ads/dates?receiverAdId=$receiverAdId&senderAdId=$senderAdId";
  }

  static String createTicketUrl = "$baseUrl/tickets/create";
  static String answerTicketUrl = "$baseUrl/tickets/answer";
  static String getTicketsUrl(
    String userId,
    String direction,
    String? sinceTimestamp,
    int limit,
  ) {
    final timestamp =
        sinceTimestamp != null ? "&sinceTimeStamp=$sinceTimestamp" : "";
    return "$baseUrl/tickets/tickets?userId=$userId&direction=$direction$timestamp&limit=$limit";
  }

  static String getTicketMessagesUrl(
    String ticketId,
    String direction,
    String? sinceTimestamp,
    int limit,
  ) {
    final timestamp =
        sinceTimestamp != null ? "&sinceTimeStamp=$sinceTimestamp" : "";
    return "$baseUrl/tickets/messages/$ticketId?&direction=$direction$timestamp&limit=$limit";
  }

  static String createWithdrawUrl = "$baseUrl/withdraws/create";
  static String deleteWithdrawUrl(String withdrawId) {
    return "$baseUrl/withdraws/delete/$withdrawId";
  }

  static String withdrawsListUrl(
    String userId,
    String direction,
    String? sinceTimestamp,
    int limit,
  ) {
    final timestamp =
        sinceTimestamp != null ? "&sinceTimeStamp=$sinceTimestamp" : "";
    return "$baseUrl/withdraws/user/$userId?direction=$direction$timestamp&limit=$limit";
  }

  static String getCarClassesUrl =
      "$baseUrl/manage/carclass?pageNo=0&pageSize=1000&sortBy=className";
}
