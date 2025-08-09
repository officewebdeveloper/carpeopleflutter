// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import 'features/car_detail/data/datasources/ad_price_remote_datasource.dart'
    as _i675;
import 'features/car_detail/data/datasources/areas_remote_datasource.dart'
    as _i657;
import 'features/car_detail/data/datasources/bookmark_remote_datasource.dart'
    as _i684;
import 'features/car_detail/data/datasources/car_classes_remote_datasource.dart'
    as _i483;
import 'features/car_detail/data/datasources/more_cars_remote_datasource.dart'
    as _i383;
import 'features/car_detail/data/repositories/ad_price_repository_impl.dart'
    as _i737;
import 'features/car_detail/data/repositories/areas_repository_impl.dart'
    as _i344;
import 'features/car_detail/data/repositories/bookmark_ad_repository_impl.dart'
    as _i114;
import 'features/car_detail/data/repositories/car_classes_repository_impl.dart'
    as _i204;
import 'features/car_detail/data/repositories/more_cars_repository_impl.dart'
    as _i988;
import 'features/car_detail/domain/repositories/ad_price_repository.dart'
    as _i349;
import 'features/car_detail/domain/repositories/areas_repository.dart' as _i728;
import 'features/car_detail/domain/repositories/bookmark_ad_repository.dart'
    as _i734;
import 'features/car_detail/domain/repositories/car_classes_repository.dart'
    as _i719;
import 'features/car_detail/domain/repositories/more_cars_repository.dart'
    as _i523;
import 'features/car_detail/domain/usescases/get_ad_prices_by_id.dart' as _i459;
import 'features/car_detail/domain/usescases/get_areas.dart' as _i158;
import 'features/car_detail/domain/usescases/get_car_classes_list.dart'
    as _i299;
import 'features/car_detail/domain/usescases/get_more_cars_by_id.dart' as _i249;
import 'features/car_detail/domain/usescases/post_bookmark_ad.dart' as _i641;
import 'features/car_detail/presentation/bloc/ad_prices_and_comments_bloc.dart'
    as _i322;
import 'features/car_detail/presentation/bloc/bookmark_ad_bloc.dart' as _i454;
import 'features/car_detail/presentation/bloc/car_classes_bloc.dart' as _i277;
import 'features/car_detail/presentation/bloc/more_cars_bloc.dart' as _i88;
import 'features/chat/data/repositories/chats_repository_impl.dart' as _i857;
import 'features/chat/data/repositories/message_repository_impl.dart' as _i847;
import 'features/chat/domain/repositories/chats_repository.dart' as _i691;
import 'features/chat/domain/repositories/message_repository.dart' as _i309;
import 'features/chat/presentation/bloc/chats_bloc.dart' as _i448;
import 'features/chat/presentation/bloc/messages_bloc.dart' as _i546;
import 'features/home/data/datasources/get_ad_remote_datasource.dart' as _i32;
import 'features/home/data/datasources/get_ads_list_remote_datasource.dart'
    as _i830;
import 'features/home/data/datasources/search_ads_remote_datasource.dart'
    as _i786;
import 'features/home/data/repositories/car_ad_repository_impl.dart' as _i937;
import 'features/home/data/repositories/car_ads_list_repository_impl.dart'
    as _i109;
import 'features/home/data/repositories/search_ads_repository_impl.dart'
    as _i508;
import 'features/home/domain/repositories/car_ad_repository.dart' as _i9;
import 'features/home/domain/repositories/car_ads_list_repository.dart' as _i52;
import 'features/home/domain/repositories/search_ads_repository.dart' as _i346;
import 'features/home/domain/usescases/get_ad_by_track_id.dart' as _i216;
import 'features/home/domain/usescases/get_ads_list.dart' as _i32;
import 'features/home/domain/usescases/post_search_ads_by_user_id.dart' as _i39;
import 'features/home/presentation/bloc/ads_list_bloc.dart' as _i232;
import 'features/home/presentation/bloc/car_ad_bloc.dart' as _i783;
import 'features/home/presentation/bloc/search_ads_bloc.dart' as _i274;
import 'features/login/data/datasources/complete_user_signup_remote_datasource.dart'
    as _i818;
import 'features/login/data/datasources/confirm_otp_code_remote_datasource.dart'
    as _i461;
import 'features/login/data/datasources/send_sms_code_remote_datasource.dart'
    as _i799;
import 'features/login/data/repositories/complete_user_signup_repository_impl.dart'
    as _i588;
import 'features/login/data/repositories/confirm_otp_code_repository_impl.dart'
    as _i698;
import 'features/login/data/repositories/send_sms_code_repository_impl.dart'
    as _i526;
import 'features/login/domain/repositories/complete_user_signup_repository.dart'
    as _i709;
import 'features/login/domain/repositories/confirm_otp_code_repository.dart'
    as _i17;
import 'features/login/domain/repositories/send_sms_code_repository.dart'
    as _i1048;
import 'features/login/domain/usescases/post_complete_user_signup.dart'
    as _i443;
import 'features/login/domain/usescases/post_confirm_otp_code.dart' as _i1045;
import 'features/login/domain/usescases/post_send_sms_code.dart' as _i514;
import 'features/login/presentation/bloc/complete_user_signup_bloc.dart'
    as _i503;
import 'features/login/presentation/bloc/confirm_otp_code_bloc.dart' as _i417;
import 'features/login/presentation/bloc/send_sms_code_bloc.dart' as _i872;
import 'features/map/data/datasources/address_remote_data_source.dart' as _i545;
import 'features/map/data/repositories/address_repository_impl.dart' as _i680;
import 'features/map/domain/repositories/address_repository.dart' as _i485;
import 'features/map/domain/usescases/get_address_by_lat_and_long.dart'
    as _i556;
import 'features/map/presentation/bloc/user_address_bloc.dart' as _i327;
import 'features/my_ads/data/datasources/delete_ad_remote_datasource.dart'
    as _i771;
import 'features/my_ads/data/datasources/my_ads_list_remote_datasource.dart'
    as _i657;
import 'features/my_ads/data/repositories/delete_ad_repository_impl.dart'
    as _i595;
import 'features/my_ads/data/repositories/my_ads_list_repository_impl.dart'
    as _i865;
import 'features/my_ads/domain/repositories/delete_ad_repository.dart' as _i393;
import 'features/my_ads/domain/repositories/my_ads_list_repository.dart'
    as _i956;
import 'features/my_ads/domain/usescases/delete_ad_by_ad_id.dart' as _i539;
import 'features/my_ads/domain/usescases/get_my_ads_list.dart' as _i755;
import 'features/my_ads/domain/usescases/hibernate_ad_by_id.dart' as _i820;
import 'features/my_ads/presentation/bloc/delete_ad_bloc.dart' as _i907;
import 'features/my_ads/presentation/bloc/my_ads_list_bloc.dart' as _i330;
import 'features/nav_manager/data/datasources/fcm_token_remote_datasource.dart'
    as _i99;
import 'features/nav_manager/data/repositories/fcm_token_repository_impl.dart'
    as _i1058;
import 'features/nav_manager/domain/repositories/fcm_token_repository.dart'
    as _i627;
import 'features/nav_manager/domain/usescases/post_update_fcm_token_by_id.dart'
    as _i978;
import 'features/new_car/data/datasources/car_brands_remote_datasource.dart'
    as _i187;
import 'features/new_car/data/datasources/car_models_remote_datasource.dart'
    as _i374;
import 'features/new_car/data/datasources/check_files_remote_datasource.dart'
    as _i952;
import 'features/new_car/data/datasources/delete_file_remote_datasource.dart'
    as _i1021;
import 'features/new_car/data/datasources/post_about_car_remote_datasource.dart'
    as _i51;
import 'features/new_car/data/datasources/post_availability_dates_remote_datasource.dart'
    as _i161;
import 'features/new_car/data/datasources/post_car_details_remote_datasource.dart'
    as _i564;
import 'features/new_car/data/datasources/post_swap_details_remote_datasource.dart'
    as _i740;
import 'features/new_car/data/datasources/start_ad_remote_datasource.dart'
    as _i200;
import 'features/new_car/data/datasources/upload_ad_file_remote_datasource.dart'
    as _i873;
import 'features/new_car/data/repositories/car_brand_repository_impl.dart'
    as _i1038;
import 'features/new_car/data/repositories/car_model_repository_impl.dart'
    as _i964;
import 'features/new_car/data/repositories/check_files_repository_impl.dart'
    as _i210;
import 'features/new_car/data/repositories/delete_file_repository_impl.dart'
    as _i772;
import 'features/new_car/data/repositories/post_about_car_repository_impl.dart'
    as _i743;
import 'features/new_car/data/repositories/post_availability_dates_repository_impl.dart'
    as _i319;
import 'features/new_car/data/repositories/post_car_details_repository_impl.dart'
    as _i665;
import 'features/new_car/data/repositories/post_swap_details_repository_impl.dart'
    as _i607;
import 'features/new_car/data/repositories/start_ad_repository_impl.dart'
    as _i1016;
import 'features/new_car/data/repositories/upload_ad_file_repository_impl.dart'
    as _i905;
import 'features/new_car/domain/repositories/car_brand_repository.dart'
    as _i815;
import 'features/new_car/domain/repositories/car_model_repository.dart'
    as _i1005;
import 'features/new_car/domain/repositories/check_files_repository.dart'
    as _i273;
import 'features/new_car/domain/repositories/delete_file_repository.dart'
    as _i715;
import 'features/new_car/domain/repositories/post_about_car_repository.dart'
    as _i682;
import 'features/new_car/domain/repositories/post_availability_dates_repository.dart'
    as _i62;
import 'features/new_car/domain/repositories/post_car_details_repository.dart'
    as _i253;
import 'features/new_car/domain/repositories/post_swap_details_repository.dart'
    as _i841;
import 'features/new_car/domain/repositories/start_ad_repository.dart' as _i829;
import 'features/new_car/domain/repositories/upload_ad_file_repository.dart'
    as _i322;
import 'features/new_car/domain/usescases/delete_file_by_track_id.dart'
    as _i1071;
import 'features/new_car/domain/usescases/get_car_brands.dart' as _i285;
import 'features/new_car/domain/usescases/get_car_models.dart' as _i661;
import 'features/new_car/domain/usescases/get_check_files_by_track_id.dart'
    as _i544;
import 'features/new_car/domain/usescases/get_start_ad_by_uid.dart' as _i599;
import 'features/new_car/domain/usescases/post_about_car.dart' as _i754;
import 'features/new_car/domain/usescases/post_car_details.dart' as _i735;
import 'features/new_car/domain/usescases/post_send_availability_dates.dart'
    as _i77;
import 'features/new_car/domain/usescases/post_swap_details.dart' as _i146;
import 'features/new_car/domain/usescases/post_upload_ad_file_by_track_id.dart'
    as _i529;
import 'features/new_car/presentation/bloc/get_car_brands_bloc.dart' as _i503;
import 'features/new_car/presentation/bloc/get_car_models_bloc.dart' as _i208;
import 'features/new_car/presentation/bloc/new_add_blocs/check_files_bloc.dart'
    as _i925;
import 'features/new_car/presentation/bloc/new_add_blocs/delete_file_bloc.dart'
    as _i147;
import 'features/new_car/presentation/bloc/new_add_blocs/send_about_car_bloc.dart'
    as _i646;
import 'features/new_car/presentation/bloc/new_add_blocs/send_availability_dates_bloc.dart'
    as _i29;
import 'features/new_car/presentation/bloc/new_add_blocs/send_car_details_bloc.dart'
    as _i356;
import 'features/new_car/presentation/bloc/new_add_blocs/send_swap_details_bloc.dart'
    as _i340;
import 'features/new_car/presentation/bloc/new_add_blocs/start_ad_bloc.dart'
    as _i295;
import 'features/new_car/presentation/bloc/new_add_blocs/upload_ad_file_bloc.dart'
    as _i380;
import 'features/notifications/data/datasources/notifications_remote_datasource.dart'
    as _i555;
import 'features/notifications/data/datasources/seen_notification_remote_datasource.dart'
    as _i400;
import 'features/notifications/data/repositories/notification_repository_impl.dart'
    as _i940;
import 'features/notifications/data/repositories/seen_notification_repository_impl.dart'
    as _i1020;
import 'features/notifications/domain/repositories/notifications_repository.dart'
    as _i332;
import 'features/notifications/domain/repositories/seen_notification_repository.dart'
    as _i718;
import 'features/notifications/domain/usescases/get_notifications_by_id.dart'
    as _i789;
import 'features/notifications/domain/usescases/seen_notification_by_id.dart'
    as _i991;
import 'features/notifications/presentation/bloc/notifications_bloc.dart'
    as _i772;
import 'features/payment/data/datasources/add_card_remote_datasource.dart'
    as _i118;
import 'features/payment/data/datasources/create_payment_remote_datasource.dart'
    as _i909;
import 'features/payment/data/datasources/delete_card_remote_datasource.dart'
    as _i144;
import 'features/payment/data/datasources/get_cards_remote_datasource.dart'
    as _i719;
import 'features/payment/data/datasources/payment_remote_datasource.dart'
    as _i983;
import 'features/payment/data/datasources/update_card_remote_datasource.dart'
    as _i239;
import 'features/payment/data/datasources/withdraw_operation_remote_datasource.dart'
    as _i243;
import 'features/payment/data/repositories/add_card_repository_impl.dart'
    as _i505;
import 'features/payment/data/repositories/create_payment_repository_impl.dart'
    as _i978;
import 'features/payment/data/repositories/delete_card_repository_impl.dart'
    as _i462;
import 'features/payment/data/repositories/get_cards_repository_impl.dart'
    as _i238;
import 'features/payment/data/repositories/payment_repository_impl.dart'
    as _i210;
import 'features/payment/data/repositories/update_card_repository_impl.dart'
    as _i688;
import 'features/payment/data/repositories/withdraw_operation_repository_impl.dart'
    as _i1016;
import 'features/payment/domain/repositories/add_card_repository.dart' as _i86;
import 'features/payment/domain/repositories/create_payment_repository.dart'
    as _i893;
import 'features/payment/domain/repositories/delete_card_repository.dart'
    as _i679;
import 'features/payment/domain/repositories/get_cards_repository.dart'
    as _i944;
import 'features/payment/domain/repositories/payment_repository.dart' as _i376;
import 'features/payment/domain/repositories/update_card_repository.dart'
    as _i695;
import 'features/payment/domain/repositories/withdraw_operation_repository.dart'
    as _i340;
import 'features/payment/domain/usescases/create_withdraw_request_by_id.dart'
    as _i532;
import 'features/payment/domain/usescases/delete_card_by_id.dart' as _i404;
import 'features/payment/domain/usescases/delete_withdraw_request_by_id.dart'
    as _i963;
import 'features/payment/domain/usescases/get_cards_by_user_id.dart' as _i477;
import 'features/payment/domain/usescases/get_withdraws_by_user_id.dart'
    as _i198;
import 'features/payment/domain/usescases/post_add_card_by_id.dart' as _i818;
import 'features/payment/domain/usescases/post_create_extend_payment_by_id.dart'
    as _i69;
import 'features/payment/domain/usescases/post_create_payment_by_id.dart'
    as _i1048;
import 'features/payment/domain/usescases/post_extend_payment_by_extend_id.dart'
    as _i343;
import 'features/payment/domain/usescases/post_payment_by_swap_id.dart'
    as _i878;
import 'features/payment/domain/usescases/put_update_card_by_id.dart' as _i30;
import 'features/payment/presentation/bloc/card_operation_bloc.dart' as _i844;
import 'features/payment/presentation/bloc/cards_bloc.dart' as _i221;
import 'features/payment/presentation/bloc/payment_bloc.dart' as _i602;
import 'features/payment/presentation/bloc/payment_operation_bloc.dart'
    as _i592;
import 'features/payment/presentation/bloc/withdraw_operation_bloc.dart'
    as _i540;
import 'features/payment/presentation/bloc/withdraws_bloc.dart' as _i347;
import 'features/profile/data/datasources/bookmarked_ads_remote_datasource.dart'
    as _i780;
import 'features/profile/data/datasources/comments_remote_datasource.dart'
    as _i215;
import 'features/profile/data/datasources/edit_user_remote_datasource.dart'
    as _i588;
import 'features/profile/data/datasources/get_user_info_datasource.dart'
    as _i620;
import 'features/profile/data/datasources/swap_history_remote_datasource.dart'
    as _i50;
import 'features/profile/data/datasources/update_user_image_remote_datasource.dart'
    as _i1002;
import 'features/profile/data/datasources/user_ads_remote_datasource.dart'
    as _i811;
import 'features/profile/data/repositories/bookmarked_ads_list_repostitory_impl.dart'
    as _i485;
import 'features/profile/data/repositories/comments_repository_impl.dart'
    as _i304;
import 'features/profile/data/repositories/edit_user_repository_impl.dart'
    as _i62;
import 'features/profile/data/repositories/get_user_info_repository_impl.dart'
    as _i861;
import 'features/profile/data/repositories/swap_history_repository_impl.dart'
    as _i822;
import 'features/profile/data/repositories/update_user_image_repository_impl.dart'
    as _i723;
import 'features/profile/data/repositories/user_ads_repository_impl.dart'
    as _i822;
import 'features/profile/domain/repositories/bookmarked_ads_list_repository.dart'
    as _i345;
import 'features/profile/domain/repositories/comments_repository.dart' as _i5;
import 'features/profile/domain/repositories/edit_user_repository.dart'
    as _i478;
import 'features/profile/domain/repositories/get_user_info_repository.dart'
    as _i846;
import 'features/profile/domain/repositories/swap_history_repository.dart'
    as _i498;
import 'features/profile/domain/repositories/update_user_image_repository.dart'
    as _i1031;
import 'features/profile/domain/repositories/user_ads_repository.dart' as _i152;
import 'features/profile/domain/usescases/get_bookmarked_ads_list.dart'
    as _i1035;
import 'features/profile/domain/usescases/get_comments_by_id.dart' as _i372;
import 'features/profile/domain/usescases/get_swap_history_by_id.dart' as _i463;
import 'features/profile/domain/usescases/get_user_ads_list_by_id.dart'
    as _i255;
import 'features/profile/domain/usescases/get_user_info_by_id.dart' as _i621;
import 'features/profile/domain/usescases/patch_update_user_drivers_license.dart'
    as _i722;
import 'features/profile/domain/usescases/patch_update_user_image.dart'
    as _i238;
import 'features/profile/domain/usescases/post_update_user_rules_by_id.dart'
    as _i131;
import 'features/profile/domain/usescases/put_edit_user_info.dart' as _i233;
import 'features/profile/presentation/bloc/bookmarked_ads_list_bloc.dart'
    as _i733;
import 'features/profile/presentation/bloc/edit_user_info_bloc.dart' as _i382;
import 'features/profile/presentation/bloc/get_user_info_bloc.dart' as _i141;
import 'features/profile/presentation/bloc/other_user_info_bloc.dart' as _i306;
import 'features/profile/presentation/bloc/swap_history_bloc.dart' as _i596;
import 'features/profile/presentation/bloc/update_user_image_bloc.dart'
    as _i464;
import 'features/profile/presentation/bloc/user_ads_list_bloc.dart' as _i922;
import 'features/settings/data/datasources/faqs_remote_datasource.dart'
    as _i943;
import 'features/settings/data/repositories/faqs_repository_impl.dart' as _i169;
import 'features/settings/domain/repositories/faqs_repository.dart' as _i594;
import 'features/settings/domain/usescases/get_faqs_list.dart' as _i1055;
import 'features/settings/presentation/bloc/faqs_list_bloc.dart' as _i486;
import 'features/support/data/datasources/answer_ticket_remote_datasource.dart'
    as _i1058;
import 'features/support/data/datasources/send_ticket_remote_datasource.dart'
    as _i775;
import 'features/support/data/datasources/ticket_messages_remote_datasource.dart'
    as _i154;
import 'features/support/data/datasources/tickets_remote_datasource.dart'
    as _i1019;
import 'features/support/data/repositories/answer_ticket_repository_impl.dart'
    as _i82;
import 'features/support/data/repositories/send_ticket_repository_impl.dart'
    as _i1011;
import 'features/support/data/repositories/ticket_messages_repository_impl.dart'
    as _i16;
import 'features/support/data/repositories/tickets_repository_impl.dart'
    as _i246;
import 'features/support/domain/repositories/answer_ticket_repository.dart'
    as _i306;
import 'features/support/domain/repositories/send_ticket_repository.dart'
    as _i763;
import 'features/support/domain/repositories/ticket_messages_repository.dart'
    as _i864;
import 'features/support/domain/repositories/tickets_repostiroy.dart' as _i562;
import 'features/support/domain/usescases/get_ticket_messages_by_ticket_id.dart'
    as _i669;
import 'features/support/domain/usescases/get_tickets_by_user_id.dart' as _i568;
import 'features/support/domain/usescases/post_answer_ticket_by_parent_ticket_id.dart'
    as _i601;
import 'features/support/domain/usescases/post_send_ticket.dart' as _i5;
import 'features/support/presentation/bloc/send_ticket_bloc.dart' as _i10;
import 'features/support/presentation/bloc/ticket_messages_bloc.dart' as _i653;
import 'features/support/presentation/bloc/tickets_bloc.dart' as _i431;
import 'features/swap/data/datasources/calc_swap_remote_datasource.dart'
    as _i819;
import 'features/swap/data/datasources/cancel_swap_request_remote_datasource.dart'
    as _i655;
import 'features/swap/data/datasources/car_condition_remote_datasource.dart'
    as _i393;
import 'features/swap/data/datasources/confirm_swap_request_remote_datasource.dart'
    as _i999;
import 'features/swap/data/datasources/get_swap_requests_remote_datasource.dart'
    as _i162;
import 'features/swap/data/datasources/send_swap_request_remote_datasource.dart'
    as _i519;
import 'features/swap/data/datasources/swap_busy_dates_remote_datasource.dart'
    as _i482;
import 'features/swap/data/datasources/swap_live_remote_datasource.dart'
    as _i743;
import 'features/swap/data/repositories/calc_swap_repository_impl.dart'
    as _i303;
import 'features/swap/data/repositories/cancel_swap_request_repository_impl.dart'
    as _i993;
import 'features/swap/data/repositories/car_condition_repository_impl.dart'
    as _i257;
import 'features/swap/data/repositories/confirm_swap_request_repository_impl.dart'
    as _i918;
import 'features/swap/data/repositories/get_swap_requests_repository_impl.dart'
    as _i59;
import 'features/swap/data/repositories/send_swap_request_repository_impl.dart'
    as _i447;
import 'features/swap/data/repositories/swap_busy_dates_repository_impl.dart'
    as _i308;
import 'features/swap/data/repositories/swap_live_repository_impl.dart'
    as _i934;
import 'features/swap/domain/repositories/calc_swap_repository.dart' as _i574;
import 'features/swap/domain/repositories/cancel_swap_request_repository.dart'
    as _i657;
import 'features/swap/domain/repositories/car_condition_repository.dart'
    as _i447;
import 'features/swap/domain/repositories/confirm_swap_request_repository.dart'
    as _i646;
import 'features/swap/domain/repositories/get_swap_requests_repository.dart'
    as _i223;
import 'features/swap/domain/repositories/send_swap_request_repository.dart'
    as _i664;
import 'features/swap/domain/repositories/swap_busy_dates_repository.dart'
    as _i1031;
import 'features/swap/domain/repositories/swap_live_repository.dart' as _i906;
import 'features/swap/domain/usescases/calc_swap_by_id.dart' as _i110;
import 'features/swap/domain/usescases/delete_cancel_swap_request.dart'
    as _i1073;
import 'features/swap/domain/usescases/get_get_swap_requests.dart' as _i635;
import 'features/swap/domain/usescases/get_swap_busy_dates_by_ad_ids.dart'
    as _i473;
import 'features/swap/domain/usescases/get_swap_live_by_id.dart' as _i940;
import 'features/swap/domain/usescases/post_confirm_swap_request.dart' as _i699;
import 'features/swap/domain/usescases/post_send_swap_request.dart' as _i76;
import 'features/swap/domain/usescases/post_update_car_condition_by_id.dart'
    as _i1061;
import 'features/swap/presentation/bloc/get_swap_requests_bloc.dart' as _i1064;
import 'features/swap/presentation/bloc/send_swap_request_bloc.dart' as _i843;
import 'features/swap/presentation/bloc/swap_dates_bloc.dart' as _i272;
import 'features/swap/presentation/bloc/swap_live_bloc.dart' as _i520;
import 'features/swap/presentation/bloc/swap_operation_bloc.dart' as _i116;
import 'features/swap_detail/data/datasources/cancel_change_location_remote_datasource.dart'
    as _i299;
import 'features/swap_detail/data/datasources/cancel_extend_time_remote_datasource.dart'
    as _i419;
import 'features/swap_detail/data/datasources/change_location_remote_datasource.dart'
    as _i182;
import 'features/swap_detail/data/datasources/confirm_change_location_datasource.dart'
    as _i465;
import 'features/swap_detail/data/datasources/confirm_extend_time_remote_datasource.dart'
    as _i681;
import 'features/swap_detail/data/datasources/extend_time_remote_datasource.dart'
    as _i262;
import 'features/swap_detail/data/datasources/rate_remote_datasource.dart'
    as _i25;
import 'features/swap_detail/data/datasources/swap_remote_datasource.dart'
    as _i837;
import 'features/swap_detail/data/datasources/take_back_remote_datasource.dart'
    as _i30;
import 'features/swap_detail/data/datasources/take_remote_datasource.dart'
    as _i445;
import 'features/swap_detail/data/repositories/cancel_change_location_repository_impl.dart'
    as _i64;
import 'features/swap_detail/data/repositories/cancel_extend_time_repository_impl.dart'
    as _i864;
import 'features/swap_detail/data/repositories/change_location_repository_impl.dart'
    as _i593;
import 'features/swap_detail/data/repositories/confirm_change_location_repository_impl.dart'
    as _i843;
import 'features/swap_detail/data/repositories/confirm_extend_time_repository_impl.dart'
    as _i132;
import 'features/swap_detail/data/repositories/extend_time_repository_impl.dart'
    as _i108;
import 'features/swap_detail/data/repositories/rate_repository_impl.dart'
    as _i733;
import 'features/swap_detail/data/repositories/swap_repository_impl.dart'
    as _i463;
import 'features/swap_detail/data/repositories/take_back_repository_impl.dart'
    as _i783;
import 'features/swap_detail/data/repositories/take_repository_impl.dart'
    as _i526;
import 'features/swap_detail/domain/repositories/cancel_extend_time_repository.dart'
    as _i546;
import 'features/swap_detail/domain/repositories/cancel_swap_location_repository.dart'
    as _i770;
import 'features/swap_detail/domain/repositories/change_location_repository.dart'
    as _i247;
import 'features/swap_detail/domain/repositories/confirm_change_location_repository.dart'
    as _i1037;
import 'features/swap_detail/domain/repositories/confirm_extend_time_repository.dart'
    as _i10;
import 'features/swap_detail/domain/repositories/extend_time_repository.dart'
    as _i302;
import 'features/swap_detail/domain/repositories/rate_repository.dart' as _i432;
import 'features/swap_detail/domain/repositories/swap_repository.dart' as _i331;
import 'features/swap_detail/domain/repositories/take_back_repository.dart'
    as _i725;
import 'features/swap_detail/domain/repositories/take_repository.dart' as _i641;
import 'features/swap_detail/domain/usescases/delete_cancel_swap_location_request.dart'
    as _i11;
import 'features/swap_detail/domain/usescases/get_swap_by_id.dart' as _i274;
import 'features/swap_detail/domain/usescases/post_cancel_extend_time_by_id.dart'
    as _i452;
import 'features/swap_detail/domain/usescases/post_change_location_request.dart'
    as _i194;
import 'features/swap_detail/domain/usescases/post_confirm_change_location_request.dart'
    as _i985;
import 'features/swap_detail/domain/usescases/post_confirm_extend_time_by_id.dart'
    as _i187;
import 'features/swap_detail/domain/usescases/post_extend_time_by_id.dart'
    as _i913;
import 'features/swap_detail/domain/usescases/post_rate_by_id.dart' as _i1035;
import 'features/swap_detail/domain/usescases/post_take_back_by_id.dart'
    as _i940;
import 'features/swap_detail/domain/usescases/post_take_car_by_id.dart'
    as _i426;
import 'features/swap_detail/presentation/bloc/location_operation_bloc.dart'
    as _i264;
import 'features/swap_detail/presentation/bloc/rate_bloc.dart' as _i1029;
import 'features/swap_detail/presentation/bloc/swap_bloc.dart' as _i1054;
import 'features/swap_detail/presentation/bloc/take_operation_bloc.dart'
    as _i946;
import 'features/swap_detail/presentation/bloc/time_operation_bloc.dart'
    as _i188;

// initializes the registration of main-scope dependencies inside of GetIt
_i174.GetIt $initGetIt(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) {
  final gh = _i526.GetItHelper(
    getIt,
    environment,
    environmentFilter,
  );
  gh.lazySingleton<_i262.ExtendTimeRemoteDatasource>(
      () => _i262.ExtendTimeRemoteDatasourceImpl());
  gh.lazySingleton<_i564.PostCarDetailsRemoteDatasource>(
      () => _i564.PostCarDetailsRemoteDatasourceImpl());
  gh.lazySingleton<_i400.SeenNotificationRemoteDatasource>(
      () => _i400.SeenNotificationRemoteDatasourceImpl());
  gh.lazySingleton<_i432.RateRepository>(() =>
      _i733.RateRepositoryImpl(datasource: gh<_i25.RateRemoteDatasource>()));
  gh.lazySingleton<_i482.SwapBusyDatesRemoteDatasource>(
      () => _i482.SwapBusyDatesRemoteDatasourceImpl());
  gh.lazySingleton<_i1031.UpdateUserImageRepository>(() =>
      _i723.UpdateUserImageRepositoryImpl(
          dataSource: gh<_i1002.UpdateUserImageRemoteDatasource>()));
  gh.lazySingleton<_i30.TakeBackRemoteDatasource>(
      () => _i30.TakeBackRemoteDatasourceImpl());
  gh.lazySingleton<_i909.CreatePaymentRemoteDatasource>(
      () => _i909.CreatePaymentRemoteDatasourceImpl());
  gh.factory<_i443.PostCompleteUserSignup>(() =>
      _i443.PostCompleteUserSignup(gh<_i709.CompleteUserSignupRepository>()));
  gh.factory<_i646.SendAboutCarBloc>(
      () => _i646.SendAboutCarBloc(gh<_i754.PostAboutCar>()));
  gh.factory<_i431.TicketsBloc>(
      () => _i431.TicketsBloc(gh<_i568.GetTicketsByUserId>()));
  gh.factory<_i343.PostExtendPaymentByExtendId>(
      () => _i343.PostExtendPaymentByExtendId(gh<_i376.PaymentRepository>()));
  gh.factory<_i878.PostPaymentBySwapId>(
      () => _i878.PostPaymentBySwapId(gh<_i376.PaymentRepository>()));
  gh.lazySingleton<_i223.GetSwapRequestsRepository>(() =>
      _i59.GetSwapRequestsRepositoryImpl(
          dataSource: gh<_i162.GetSwapRequestsRemoteDatasource>()));
  gh.lazySingleton<_i465.ConfirmChangeLocationRemoteDatasource>(
      () => _i465.ConfirmChangeLocationRemoteDatasourceImpl());
  gh.factory<_i789.GetNotificationsById>(
      () => _i789.GetNotificationsById(gh<_i332.NotificationRepository>()));
  gh.lazySingleton<_i771.DeleteAdRemoteDatasource>(
      () => _i771.DeleteAdRemoteDatasourceImpl());
  gh.factory<_i322.AdPricesAndCommentsBloc>(
      () => _i322.AdPricesAndCommentsBloc(gh<_i459.GetAdPricesById>()));
  gh.lazySingleton<_i1031.SwapBusyDatesRepository>(() =>
      _i308.SwapBusyDatesRepositoryImpl(
          datasource: gh<_i482.SwapBusyDatesRemoteDatasource>()));
  gh.lazySingleton<_i383.MoreCarsRemoteDatasource>(
      () => _i383.MoreCarsRemoteDatasourceImpl());
  gh.lazySingleton<_i374.CarModelsRemoteDatasource>(
      () => _i374.CarModelsRemoteDatasourceImpl());
  gh.factory<_i347.WithdrawsBloc>(
      () => _i347.WithdrawsBloc(gh<_i198.GetWithdrawsByUserId>()));
  gh.lazySingleton<_i657.MyAdsListRemoteDatasource>(
      () => _i657.MyAdsListRemoteDatasourceImpl());
  gh.lazySingleton<_i728.AreasRepository>(() =>
      _i344.AreasRepositoryImpl(datasource: gh<_i657.AreasRemoteDatasource>()));
  gh.lazySingleton<_i841.PostSwapDetailsRepository>(() =>
      _i607.PostSwapDetailsRepositoryImpl(
          dataSource: gh<_i740.PostSwapDetailsRemoteDatasource>()));
  gh.factory<_i88.MoreCarsBloc>(
      () => _i88.MoreCarsBloc(gh<_i249.GetMoreCarsById>()));
  gh.lazySingleton<_i681.ConfirmExtendTimeRemoteDatasource>(
      () => _i681.ConfirmExtendTimeRemoteDatasourceImpl());
  gh.lazySingleton<_i695.UpdateCardRepository>(() =>
      _i688.UpdateCardRepositoryImpl(
          datasource: gh<_i239.UpdateCardRemoteDatasource>()));
  gh.lazySingleton<_i691.ChatsRepository>(() => _i857.ChatsRepositoryImpl());
  gh.factory<_i39.PostSearchAdsByUserId>(
      () => _i39.PostSearchAdsByUserId(gh<_i346.SearchAdsRepository>()));
  gh.lazySingleton<_i273.CheckFilesRepository>(() =>
      _i210.CheckFilesRepositoryImpl(
          dataSource: gh<_i952.CheckFilesRemoteDatasource>()));
  gh.lazySingleton<_i1019.TicketsRemoteDatasource>(
      () => _i1019.TicketsRemoteDatasourceImpl());
  gh.lazySingleton<_i485.AddressRepository>(() =>
      _i680.UserAddressRepositoryImpl(
          dataSource: gh<_i545.AddressRemoteDatasoure>()));
  gh.lazySingleton<_i956.MyAdsListRepository>(() =>
      _i865.MyAdsListRepositoryImpl(
          dataSource: gh<_i657.MyAdsListRemoteDatasource>()));
  gh.lazySingleton<_i646.ConfirmSwapRequestRepository>(() =>
      _i918.ConfirmSwapRequestRepositoryImpl(
          dataSource: gh<_i999.ConfirmSwapRequestRemoteDatasource>()));
  gh.lazySingleton<_i830.GetAdsListRemoteDatasource>(
      () => _i830.GetAdsListRemoteDatasourceImpl());
  gh.lazySingleton<_i655.CancelSwapRequestRemoteDatasource>(
      () => _i655.CancelSwapRequestRemoteDatasourceImpl());
  gh.lazySingleton<_i419.CancelExtendTimeRemoteDatasource>(
      () => _i419.CancelExtendTimeRemoteDatasourceImpl());
  gh.factory<_i733.BookmarkedAdsListBloc>(
      () => _i733.BookmarkedAdsListBloc(gh<_i1035.GetBookmarkedAdsList>()));
  gh.lazySingleton<_i483.CarClassesRemoteDatasource>(
      () => _i483.CarClassesRemoteDatasourceImpl());
  gh.lazySingleton<_i620.GetUserInfoRemoteDatasource>(
      () => _i620.GetUserInfoRemoteDatasourceImpl());
  gh.lazySingleton<_i345.BookmarkedAdsListRepository>(() =>
      _i485.BookmarkedAdsListRepositoryImpl(
          dataSource: gh<_i780.BookmarkedAdsRemoteDatasource>()));
  gh.factory<_i147.DeleteFileBloc>(
      () => _i147.DeleteFileBloc(gh<_i1071.DeleteFileByTrackId>()));
  gh.lazySingleton<_i10.ConfirmExtendTimeRepository>(() =>
      _i132.ConfirmExtendTimeRepositoryImpl(
          datasource: gh<_i681.ConfirmExtendTimeRemoteDatasource>()));
  gh.lazySingleton<_i799.SendSmsCodeRemoteDatasoure>(
      () => _i799.SendSmsCodeRemoteDatasoureImpl());
  gh.factory<_i1035.GetBookmarkedAdsList>(() =>
      _i1035.GetBookmarkedAdsList(gh<_i345.BookmarkedAdsListRepository>()));
  gh.lazySingleton<_i50.SwapHistoryRemoteDatasource>(
      () => _i50.SwapHistoryRemoteDatasourceImpl());
  gh.lazySingleton<_i99.FcmTokenRemoteDatasource>(
      () => _i99.FcmTokenRemoteDatasourceImpl());
  gh.lazySingleton<_i1058.AnswerTicketRemoteDatasource>(
      () => _i1058.AnswerTicketRemoteDatasourceImpl());
  gh.lazySingleton<_i478.EditUserRepository>(() => _i62.EditUserRepositoryImpl(
      dataSource: gh<_i588.EditUserRemoteDatasoure>()));
  gh.factory<_i116.SwapOperationBloc>(() => _i116.SwapOperationBloc(
        gh<_i699.PostConfirmSwapRequest>(),
        gh<_i1073.DeleteCancelSwapRequest>(),
      ));
  gh.lazySingleton<_i818.CompeleteUserSignupRemoteDatasoure>(
      () => _i818.CompeleteUserSignupRemoteDatasoureImpl());
  gh.lazySingleton<_i154.TicketMessagesRemoteDatasource>(
      () => _i154.TicketMessagesRemoteDatasourceImpl());
  gh.factory<_i249.GetMoreCarsById>(
      () => _i249.GetMoreCarsById(gh<_i523.MoreCarsRepository>()));
  gh.lazySingleton<_i306.AnswerTicketRepository>(() =>
      _i82.AnswerTicketRepositoryImpl(
          dataSource: gh<_i1058.AnswerTicketRemoteDatasource>()));
  gh.lazySingleton<_i299.CancelChangeLocationRemoteDatasource>(
      () => _i299.CancelChangeLocationRemoteDatasourceImpl());
  gh.factory<_i330.MyAdsListBloc>(
      () => _i330.MyAdsListBloc(gh<_i755.GetMyAdsList>()));
  gh.factory<_i452.PostCancelExtendTimeById>(() =>
      _i452.PostCancelExtendTimeById(gh<_i546.CancelExtendTimeRepository>()));
  gh.lazySingleton<_i215.CommentsRemoteDatasource>(
      () => _i215.CommentsRemoteDatasourceImpl());
  gh.lazySingleton<_i719.GetCardsRemoteDatasource>(
      () => _i719.GetCardsRemoteDatasourceImpl());
  gh.factory<_i635.GetGetSwapRequests>(
      () => _i635.GetGetSwapRequests(gh<_i223.GetSwapRequestsRepository>()));
  gh.factory<_i1045.PostConfirmOtpCode>(
      () => _i1045.PostConfirmOtpCode(gh<_i17.ConfirmOtpCodeRepository>()));
  gh.factory<_i404.DeleteCardById>(
      () => _i404.DeleteCardById(gh<_i679.DeleteCardRepository>()));
  gh.lazySingleton<_i819.CalcSwapRemoteDatasource>(
      () => _i819.CalcSwapRemoteDatasourceImpl());
  gh.lazySingleton<_i864.TicketMessagesRepository>(() =>
      _i16.TicketMessagesRepositoryImpl(
          datasource: gh<_i154.TicketMessagesRemoteDatasource>()));
  gh.lazySingleton<_i786.SearchAdsRemoteDatasource>(
      () => _i786.SearchAdsRemoteDatasourceImpl());
  gh.lazySingleton<_i709.CompleteUserSignupRepository>(() =>
      _i588.CompleteUserSignupRepositoryImpl(
          dataSource: gh<_i818.CompeleteUserSignupRemoteDatasoure>()));
  gh.factory<_i503.CompleteUserSignupBloc>(
      () => _i503.CompleteUserSignupBloc(gh<_i443.PostCompleteUserSignup>()));
  gh.lazySingleton<_i247.ChangeLocationRepository>(() =>
      _i593.ChangeLocationRepositoryImpl(
          datasource: gh<_i182.ChangeLocationRemoteDatasource>()));
  gh.lazySingleton<_i162.GetSwapRequestsRemoteDatasource>(
      () => _i162.GetSwapRequestsRemoteDatasourceImpl());
  gh.factory<_i1073.DeleteCancelSwapRequest>(() =>
      _i1073.DeleteCancelSwapRequest(gh<_i657.CancelSwapRequestRepository>()));
  gh.factory<_i459.GetAdPricesById>(
      () => _i459.GetAdPricesById(gh<_i349.AdPriceRepository>()));
  gh.lazySingleton<_i943.FaqsRemoteDatasource>(
      () => _i943.FaqsRemoteDatasourceImpl());
  gh.lazySingleton<_i893.CreatePaymentRepository>(() =>
      _i978.CreatePaymentRepositoryImpl(
          datasource: gh<_i909.CreatePaymentRemoteDatasource>()));
  gh.lazySingleton<_i999.ConfirmSwapRequestRemoteDatasource>(
      () => _i999.ConfirmSwapRequestRemoteDatasourceImpl());
  gh.factory<_i146.PostSwapDetails>(
      () => _i146.PostSwapDetails(gh<_i841.PostSwapDetailsRepository>()));
  gh.factory<_i599.GetStartAdByUid>(
      () => _i599.GetStartAdByUid(gh<_i829.StartAdRepository>()));
  gh.lazySingleton<_i239.UpdateCardRemoteDatasource>(
      () => _i239.UpdateCardRemoteDatasourceImpl());
  gh.lazySingleton<_i983.PaymentRemoteDatasource>(
      () => _i983.PaymentRemoteDatasourceImpl());
  gh.lazySingleton<_i743.SwapLiveRemoteDatasource>(
      () => _i743.SwapLiveRemoteDatasourceImpl());
  gh.lazySingleton<_i309.MessageRepository>(
      () => _i847.MessageRepositoryImpl());
  gh.lazySingleton<_i161.PostAvailabilityDatesRemoteDatasource>(
      () => _i161.PostAvailabilityDatesRemoteDatasourceImpl());
  gh.lazySingleton<_i664.SendSwapRequestRepository>(() =>
      _i447.SendSwapRequestRepositoryImpl(
          dataSource: gh<_i519.SendSwapRequestRemoteDatasource>()));
  gh.lazySingleton<_i682.PostAboutCarRepository>(() =>
      _i743.PostAboutCarRepositoryImpl(
          dataSource: gh<_i51.PostAboutCarRemoteDatasource>()));
  gh.lazySingleton<_i393.CarConditionRemoteDatasource>(
      () => _i393.CarConditionRemoteDatasourceImpl());
  gh.lazySingleton<_i32.GetAdRemoteDatasource>(
      () => _i32.GetAdRemoteDatasourceImpl());
  gh.factory<_i514.PostSendSmsCode>(
      () => _i514.PostSendSmsCode(gh<_i1048.SendSmsCodeRepository>()));
  gh.lazySingleton<_i815.CarBrandRepository>(() =>
      _i1038.CarBrandRepositoryImpl(
          dataSource: gh<_i187.CarBrandsRemoteDatasource>()));
  gh.lazySingleton<_i445.TakeRemoteDatasource>(
      () => _i445.TakeRemoteDatasourceImpl());
  gh.lazySingleton<_i811.UserAdsRemoteDatasource>(
      () => _i811.UserAdsRemoteDatasourceImpl());
  gh.lazySingleton<_i182.ChangeLocationRemoteDatasource>(
      () => _i182.ChangeLocationRemoteDatasourceImpl());
  gh.lazySingleton<_i574.CalcSwapRepository>(() => _i303.CalcSwapRepositoryImpl(
      datasource: gh<_i819.CalcSwapRemoteDatasource>()));
  gh.factory<_i372.GetCommentsById>(
      () => _i372.GetCommentsById(gh<_i5.CommentsRepository>()));
  gh.factory<_i232.AdsListBloc>(() => _i232.AdsListBloc(gh<_i32.GetAdsList>()));
  gh.lazySingleton<_i594.FaqsRepository>(() =>
      _i169.FaqsRepositoryImpl(dataSource: gh<_i943.FaqsRemoteDatasource>()));
  gh.factory<_i448.ChatsBloc>(
      () => _i448.ChatsBloc(gh<_i691.ChatsRepository>()));
  gh.lazySingleton<_i243.WithdrawOperationRemoteDatasource>(
      () => _i243.WithdrawOperationRemoteDatasourceImpl());
  gh.factory<_i907.DeleteAdBloc>(() => _i907.DeleteAdBloc(
        gh<_i539.DeleteAdByAdId>(),
        gh<_i820.HibernateAdByAdId>(),
      ));
  gh.factory<_i382.EditUserInfoBloc>(
      () => _i382.EditUserInfoBloc(gh<_i233.PutEditUserInfo>()));
  gh.lazySingleton<_i684.BookmarkRemoteDatasource>(
      () => _i684.BookmarkRemoteDatasourceImpl());
  gh.lazySingleton<_i1021.DeleteFileRemoteDatasource>(
      () => _i1021.DeleteFileRemoteDatasourceImpl());
  gh.lazySingleton<_i740.PostSwapDetailsRemoteDatasource>(
      () => _i740.PostSwapDetailsRemoteDatasourceImpl());
  gh.lazySingleton<_i144.DeleteCardRemoteDatasource>(
      () => _i144.DeleteCardRemoteDatasourceImpl());
  gh.lazySingleton<_i152.UserAdsRepository>(() => _i822.UserAdsRepositoryImpl(
      dataSource: gh<_i811.UserAdsRemoteDatasource>()));
  gh.lazySingleton<_i187.CarBrandsRemoteDatasource>(
      () => _i187.CarBrandsRemoteDatasourceImpl());
  gh.lazySingleton<_i1002.UpdateUserImageRemoteDatasource>(
      () => _i1002.UpdateUserImageRemoteDatasoureImpl());
  gh.factory<_i464.UpdateUserImageBloc>(
      () => _i464.UpdateUserImageBloc(gh<_i238.PatchUpdateUserImage>()));
  gh.lazySingleton<_i447.CarConditionRepository>(() =>
      _i257.CarConditionRepositoryImpl(
          datasource: gh<_i393.CarConditionRemoteDatasource>()));
  gh.lazySingleton<_i846.GetUserInfoRepository>(() =>
      _i861.GetUserInfoRepositoryImpl(
          dataSource: gh<_i620.GetUserInfoRemoteDatasource>()));
  gh.lazySingleton<_i545.AddressRemoteDatasoure>(
      () => _i545.AddressRemoteDatasoureImpl());
  gh.lazySingleton<_i588.EditUserRemoteDatasoure>(
      () => _i588.EditUserRemoteDatasoureImpl());
  gh.factory<_i540.WithdrawOperationBloc>(() => _i540.WithdrawOperationBloc(
        gh<_i532.CreateWithdrawRequestById>(),
        gh<_i963.DeleteWithdrawRequestById>(),
      ));
  gh.factory<_i1061.PostUpdateCarConditionById>(() =>
      _i1061.PostUpdateCarConditionById(gh<_i447.CarConditionRepository>()));
  gh.lazySingleton<_i780.BookmarkedAdsRemoteDatasource>(
      () => _i780.BookmarkedAdsRemoteDatasourceImpl());
  gh.factory<_i503.GetCarBrandsBloc>(
      () => _i503.GetCarBrandsBloc(gh<_i285.GetCarBrands>()));
  gh.factory<_i1071.DeleteFileByTrackId>(
      () => _i1071.DeleteFileByTrackId(gh<_i715.DeleteFileRepository>()));
  gh.lazySingleton<_i657.CancelSwapRequestRepository>(() =>
      _i993.CancelSwapRequestRepositoryImpl(
          dataSource: gh<_i655.CancelSwapRequestRemoteDatasource>()));
  gh.factory<_i272.SwapDatesBloc>(
      () => _i272.SwapDatesBloc(gh<_i473.GetSwapBusyDatesByAdIds>()));
  gh.factory<_i699.PostConfirmSwapRequest>(() =>
      _i699.PostConfirmSwapRequest(gh<_i646.ConfirmSwapRequestRepository>()));
  gh.factory<_i188.TimeOperationBloc>(() => _i188.TimeOperationBloc(
        gh<_i913.PostExtendTimeById>(),
        gh<_i187.PostConfirmExtendTimeById>(),
        gh<_i452.PostCancelExtendTimeById>(),
      ));
  gh.factory<_i477.GetCardsByUserId>(
      () => _i477.GetCardsByUserId(gh<_i944.GetCardsRepository>()));
  gh.factory<_i69.PostCreateExtendPaymentById>(() =>
      _i69.PostCreateExtendPaymentById(gh<_i893.CreatePaymentRepository>()));
  gh.factory<_i1048.PostCreatePaymentById>(
      () => _i1048.PostCreatePaymentById(gh<_i893.CreatePaymentRepository>()));
  gh.lazySingleton<_i331.SwapRepository>(() =>
      _i463.SwapRepositoryImpl(datasource: gh<_i837.SwapRemoteDatasource>()));
  gh.factory<_i486.FaqsListBloc>(
      () => _i486.FaqsListBloc(gh<_i1055.GetFaqsList>()));
  gh.lazySingleton<_i675.AdPriceRemoteDatasource>(
      () => _i675.AdPriceRemoteDatasourceImpl());
  gh.factory<_i940.GetSwapLiveById>(
      () => _i940.GetSwapLiveById(gh<_i906.SwapLiveRepository>()));
  gh.factory<_i913.PostExtendTimeById>(
      () => _i913.PostExtendTimeById(gh<_i302.ExtendTimeRepository>()));
  gh.factory<_i30.PutUpdateCardById>(
      () => _i30.PutUpdateCardById(gh<_i695.UpdateCardRepository>()));
  gh.lazySingleton<_i555.NotificationsRemoteDatasource>(
      () => _i555.NotificationsRemoteDatasourceImpl());
  gh.lazySingleton<_i719.CarClassesRepository>(() =>
      _i204.CarClassesRepositoryImpl(
          datasource: gh<_i483.CarClassesRemoteDatasource>()));
  gh.lazySingleton<_i679.DeleteCardRepository>(() =>
      _i462.DeleteCardRepositoryImpl(
          datasource: gh<_i144.DeleteCardRemoteDatasource>()));
  gh.lazySingleton<_i562.TicketsRepository>(() => _i246.TicketsRepositoryImpl(
      datasource: gh<_i1019.TicketsRemoteDatasource>()));
  gh.factory<_i978.PostUpdateFcmTokenById>(
      () => _i978.PostUpdateFcmTokenById(gh<_i627.FcmTokenRepository>()));
  gh.factory<_i641.PostBookmarkAd>(
      () => _i641.PostBookmarkAd(gh<_i734.BookmarkAdRepository>()));
  gh.lazySingleton<_i51.PostAboutCarRemoteDatasource>(
      () => _i51.PostAboutCarRemoteDatasourceImpl());
  gh.factory<_i454.BookmarkAdBloc>(
      () => _i454.BookmarkAdBloc(gh<_i641.PostBookmarkAd>()));
  gh.lazySingleton<_i1005.CarModelRepository>(() =>
      _i964.CarModelRepositoryImpl(
          dataSource: gh<_i374.CarModelsRemoteDatasource>()));
  gh.factory<_i110.CalcSwapById>(
      () => _i110.CalcSwapById(gh<_i574.CalcSwapRepository>()));
  gh.lazySingleton<_i519.SendSwapRequestRemoteDatasource>(
      () => _i519.SendSwapRequestRemoteDatasourceImpl());
  gh.factory<_i940.PostTakeBackCarById>(
      () => _i940.PostTakeBackCarById(gh<_i725.TakeBackRepository>()));
  gh.lazySingleton<_i627.FcmTokenRepository>(() =>
      _i1058.FcmTokenRepositoryImpl(
          datasource: gh<_i99.FcmTokenRemoteDatasource>()));
  gh.lazySingleton<_i725.TakeBackRepository>(() => _i783.TakeBackRepositoryImpl(
      datasource: gh<_i30.TakeBackRemoteDatasource>()));
  gh.lazySingleton<_i952.CheckFilesRemoteDatasource>(
      () => _i952.CheckFilesRemoteDatasourceImpl());
  gh.factory<_i1054.SwapBloc>(() => _i1054.SwapBloc(gh<_i274.GetSwapById>()));
  gh.lazySingleton<_i25.RateRemoteDatasource>(
      () => _i25.RateRemoteDatasourceImpl());
  gh.lazySingleton<_i837.SwapRemoteDatasource>(
      () => _i837.SwapRemoteDatasourceImpl());
  gh.lazySingleton<_i322.UploadAdFileRepository>(() =>
      _i905.UploadAdFileRepositoryImpl(
          dataSource: gh<_i873.UploadAdFileRemoteDatasource>()));
  gh.lazySingleton<_i86.AddCardRepository>(() => _i505.AddCardRepositoryImpl(
      datasource: gh<_i118.AddCardRemoteDatasource>()));
  gh.lazySingleton<_i200.StartAdRemoteDatasource>(
      () => _i200.StartAdRemoteDatasourceImpl());
  gh.lazySingleton<_i253.PostCarDetailsRepository>(() =>
      _i665.PostCarDetailsRepositoryImpl(
          dataSource: gh<_i564.PostCarDetailsRemoteDatasource>()));
  gh.factory<_i529.PostUploadAdFileByTrackId>(() =>
      _i529.PostUploadAdFileByTrackId(gh<_i322.UploadAdFileRepository>()));
  gh.factory<_i32.GetAdsList>(
      () => _i32.GetAdsList(gh<_i52.CarAdsListRepository>()));
  gh.lazySingleton<_i873.UploadAdFileRemoteDatasource>(
      () => _i873.UploadAdFileRemoteDatasourceImpl());
  gh.factory<_i327.UserAddressBloc>(
      () => _i327.UserAddressBloc(gh<_i556.GetAddressByLatAndLong>()));
  gh.lazySingleton<_i775.SendTicketRemoteDatasource>(
      () => _i775.SendTicketRemoteDatasourceImpl());
  gh.factory<_i274.SearchAdsBloc>(
      () => _i274.SearchAdsBloc(gh<_i39.PostSearchAdsByUserId>()));
  gh.factory<_i131.PostUpdateUserRulesById>(
      () => _i131.PostUpdateUserRulesById(gh<_i478.EditUserRepository>()));
  gh.factory<_i233.PutEditUserInfo>(
      () => _i233.PutEditUserInfo(gh<_i478.EditUserRepository>()));
  gh.lazySingleton<_i657.AreasRemoteDatasource>(
      () => _i657.AreasRemoteDatasourceImpl());
  gh.factory<_i592.PaymentOperationBloc>(() => _i592.PaymentOperationBloc(
        gh<_i1048.PostCreatePaymentById>(),
        gh<_i69.PostCreateExtendPaymentById>(),
      ));
  gh.lazySingleton<_i715.DeleteFileRepository>(() =>
      _i772.DeleteFileRepositoryImpl(
          dataSource: gh<_i1021.DeleteFileRemoteDatasource>()));
  gh.factory<_i11.DeleteCancelChangeLocationRequest>(() =>
      _i11.DeleteCancelChangeLocationRequest(
          gh<_i770.CancelChangeLocationRepository>()));
  gh.factory<_i922.UserAdsListBloc>(
      () => _i922.UserAdsListBloc(gh<_i255.GetUserAdsListById>()));
  gh.factory<_i532.CreateWithdrawRequestById>(() =>
      _i532.CreateWithdrawRequestById(gh<_i340.WithdrawOperationRepository>()));
  gh.factory<_i963.DeleteWithdrawRequestById>(() =>
      _i963.DeleteWithdrawRequestById(gh<_i340.WithdrawOperationRepository>()));
  gh.factory<_i198.GetWithdrawsByUserId>(() =>
      _i198.GetWithdrawsByUserId(gh<_i340.WithdrawOperationRepository>()));
  gh.factory<_i221.CardsBloc>(
      () => _i221.CardsBloc(gh<_i477.GetCardsByUserId>()));
  gh.lazySingleton<_i461.ConfirmOtpCodeRemoteDatasoure>(
      () => _i461.ConfirmOtpCodeRemoteDatasoureImpl());
  gh.factory<_i264.LocationOperationBloc>(() => _i264.LocationOperationBloc(
        gh<_i194.PostChangeLocationRequest>(),
        gh<_i985.PostConfirmChangeLocationRequest>(),
        gh<_i11.DeleteCancelChangeLocationRequest>(),
      ));
  gh.factory<_i340.SendSwapDetailsBloc>(
      () => _i340.SendSwapDetailsBloc(gh<_i146.PostSwapDetails>()));
  gh.lazySingleton<_i118.AddCardRemoteDatasource>(
      () => _i118.AddCardRemoteDatasourceImpl());
  gh.factory<_i735.PostCarDetails>(
      () => _i735.PostCarDetails(gh<_i253.PostCarDetailsRepository>()));
  gh.factory<_i872.SendSmsCodeBloc>(
      () => _i872.SendSmsCodeBloc(gh<_i514.PostSendSmsCode>()));
  gh.factory<_i141.GetUserInfoBloc>(
      () => _i141.GetUserInfoBloc(gh<_i621.GetUserInfoById>()));
  gh.factory<_i306.OtherUserInfoBloc>(
      () => _i306.OtherUserInfoBloc(gh<_i621.GetUserInfoById>()));
  gh.lazySingleton<_i5.CommentsRepository>(() => _i304.CommentsRepositoryImpl(
      datasource: gh<_i215.CommentsRemoteDatasource>()));
  gh.factory<_i653.TicketMessagesBloc>(
      () => _i653.TicketMessagesBloc(gh<_i669.GetTicketMessagesByTicketId>()));
  gh.lazySingleton<_i523.MoreCarsRepository>(() => _i988.MoreCarsRepositoryImpl(
      datasource: gh<_i383.MoreCarsRemoteDatasource>()));
  gh.factory<_i755.GetMyAdsList>(
      () => _i755.GetMyAdsList(gh<_i956.MyAdsListRepository>()));
  gh.factory<_i772.NotificationsBloc>(
      () => _i772.NotificationsBloc(gh<_i789.GetNotificationsById>()));
  gh.lazySingleton<_i718.SeenNotificationRepository>(() =>
      _i1020.SeenNotificationRepositoryImpl(
          datasource: gh<_i400.SeenNotificationRemoteDatasource>()));
  gh.factory<_i208.GetCarModelsBloc>(
      () => _i208.GetCarModelsBloc(gh<_i661.GetCarModels>()));
  gh.factory<_i844.CardOperationBloc>(() => _i844.CardOperationBloc(
        gh<_i818.PostAddCardById>(),
        gh<_i30.PutUpdateCardById>(),
        gh<_i404.DeleteCardById>(),
      ));
  gh.lazySingleton<_i734.BookmarkAdRepository>(() =>
      _i114.BookmarkAdRepositoryImpl(
          dataSource: gh<_i684.BookmarkRemoteDatasource>()));
  gh.factory<_i277.CarClassesBloc>(
      () => _i277.CarClassesBloc(gh<_i299.GetCarClassesList>()));
  gh.factory<_i621.GetUserInfoById>(
      () => _i621.GetUserInfoById(gh<_i846.GetUserInfoRepository>()));
  gh.lazySingleton<_i9.CarAdRepository>(() =>
      _i937.CarAdRepositoryImpl(dataSource: gh<_i32.GetAdRemoteDatasource>()));
  gh.factory<_i601.PostAnswerTicketByParentTicketId>(() =>
      _i601.PostAnswerTicketByParentTicketId(
          gh<_i306.AnswerTicketRepository>()));
  gh.factory<_i1055.GetFaqsList>(
      () => _i1055.GetFaqsList(gh<_i594.FaqsRepository>()));
  gh.factory<_i274.GetSwapById>(
      () => _i274.GetSwapById(gh<_i331.SwapRepository>()));
  gh.factory<_i77.PostSendAvailibilityDates>(() =>
      _i77.PostSendAvailibilityDates(
          gh<_i62.PostAvailabilityDatesRepository>()));
  gh.factory<_i187.PostConfirmExtendTimeById>(() =>
      _i187.PostConfirmExtendTimeById(gh<_i10.ConfirmExtendTimeRepository>()));
  gh.factory<_i76.PostSendSwapRequest>(
      () => _i76.PostSendSwapRequest(gh<_i664.SendSwapRequestRepository>()));
  gh.factory<_i10.SendTicketBloc>(() => _i10.SendTicketBloc(
        gh<_i5.PostSendTicket>(),
        gh<_i601.PostAnswerTicketByParentTicketId>(),
      ));
  gh.lazySingleton<_i763.SendTicketRepository>(() =>
      _i1011.SendTicketRepositoryImpl(
          dataSource: gh<_i775.SendTicketRemoteDatasource>()));
  gh.factory<_i356.SendCarDetailsBloc>(
      () => _i356.SendCarDetailsBloc(gh<_i735.PostCarDetails>()));
  gh.lazySingleton<_i1037.ConfirmChangeLocationRepository>(() =>
      _i843.ConfirmChangeLocationRepositoryImpl(
          datasource: gh<_i465.ConfirmChangeLocationRemoteDatasource>()));
  gh.factory<_i602.PaymentBloc>(() => _i602.PaymentBloc(
        gh<_i878.PostPaymentBySwapId>(),
        gh<_i343.PostExtendPaymentByExtendId>(),
      ));
  gh.factory<_i380.UploadAdFileBloc>(
      () => _i380.UploadAdFileBloc(gh<_i529.PostUploadAdFileByTrackId>()));
  gh.factory<_i417.ConfirmOtpCodeBloc>(
      () => _i417.ConfirmOtpCodeBloc(gh<_i1045.PostConfirmOtpCode>()));
  gh.lazySingleton<_i17.ConfirmOtpCodeRepository>(() =>
      _i698.ConfirmOtpCodeRepositoryImpl(
          dataSource: gh<_i461.ConfirmOtpCodeRemoteDatasoure>()));
  gh.factory<_i285.GetCarBrands>(
      () => _i285.GetCarBrands(gh<_i815.CarBrandRepository>()));
  gh.lazySingleton<_i302.ExtendTimeRepository>(() =>
      _i108.ExtendTimeRepositoryImpl(
          datasource: gh<_i262.ExtendTimeRemoteDatasource>()));
  gh.lazySingleton<_i393.DeleteAdRepository>(() => _i595.DeleteAdRepositoryImpl(
      dataSource: gh<_i771.DeleteAdRemoteDatasource>()));
  gh.lazySingleton<_i498.SwapHistoryRepository>(() =>
      _i822.SwapHistoryRepositoryImpl(
          datasource: gh<_i50.SwapHistoryRemoteDatasource>()));
  gh.factory<_i843.SendSwapRequestBloc>(() => _i843.SendSwapRequestBloc(
        gh<_i76.PostSendSwapRequest>(),
        gh<_i110.CalcSwapById>(),
      ));
  gh.factory<_i539.DeleteAdByAdId>(
      () => _i539.DeleteAdByAdId(gh<_i393.DeleteAdRepository>()));
  gh.factory<_i820.HibernateAdByAdId>(
      () => _i820.HibernateAdByAdId(gh<_i393.DeleteAdRepository>()));
  gh.factory<_i546.MessagesBloc>(() => _i546.MessagesBloc(
        gh<_i309.MessageRepository>(),
        chatId: gh<String>(),
      ));
  gh.factory<_i1064.GetSwapRequestsBloc>(
      () => _i1064.GetSwapRequestsBloc(gh<_i635.GetGetSwapRequests>()));
  gh.factory<_i299.GetCarClassesList>(
      () => _i299.GetCarClassesList(gh<_i719.CarClassesRepository>()));
  gh.factory<_i255.GetUserAdsListById>(
      () => _i255.GetUserAdsListById(gh<_i152.UserAdsRepository>()));
  gh.factory<_i818.PostAddCardById>(
      () => _i818.PostAddCardById(gh<_i86.AddCardRepository>()));
  gh.lazySingleton<_i770.CancelChangeLocationRepository>(() =>
      _i64.CancelChangeLocationRepositoryImpl(
          datasource: gh<_i299.CancelChangeLocationRemoteDatasource>()));
  gh.lazySingleton<_i332.NotificationRepository>(() =>
      _i940.NotificationRepositoryImpl(
          datasource: gh<_i555.NotificationsRemoteDatasource>()));
  gh.factory<_i473.GetSwapBusyDatesByAdIds>(() =>
      _i473.GetSwapBusyDatesByAdIds(gh<_i1031.SwapBusyDatesRepository>()));
  gh.lazySingleton<_i546.CancelExtendTimeRepository>(() =>
      _i864.CancelExtendTimeRepositoryImpl(
          datasource: gh<_i419.CancelExtendTimeRemoteDatasource>()));
  gh.lazySingleton<_i829.StartAdRepository>(() => _i1016.StartAdRepositoryImpl(
      dataSource: gh<_i200.StartAdRemoteDatasource>()));
  gh.factory<_i946.TakeOperationBloc>(() => _i946.TakeOperationBloc(
        gh<_i426.PostTakeCarById>(),
        gh<_i940.PostTakeBackCarById>(),
      ));
  gh.factory<_i295.StartAdBloc>(
      () => _i295.StartAdBloc(gh<_i599.GetStartAdByUid>()));
  gh.lazySingleton<_i906.SwapLiveRepository>(() => _i934.SwapLiveRepositoryImpl(
      dataSource: gh<_i743.SwapLiveRemoteDatasource>()));
  gh.lazySingleton<_i349.AdPriceRepository>(() => _i737.AdPriceRepositoryImpl(
      datasource: gh<_i675.AdPriceRemoteDatasource>()));
  gh.lazySingleton<_i52.CarAdsListRepository>(() =>
      _i109.CarAdsListRepositoryImpl(
          dataSource: gh<_i830.GetAdsListRemoteDatasource>()));
  gh.lazySingleton<_i1048.SendSmsCodeRepository>(() =>
      _i526.SendSmsCodeRepositoryImpl(
          dataSource: gh<_i799.SendSmsCodeRemoteDatasoure>()));
  gh.factory<_i29.SendAvailabilityDatesBloc>(() =>
      _i29.SendAvailabilityDatesBloc(gh<_i77.PostSendAvailibilityDates>()));
  gh.factory<_i5.PostSendTicket>(
      () => _i5.PostSendTicket(gh<_i763.SendTicketRepository>()));
  gh.factory<_i985.PostConfirmChangeLocationRequest>(() =>
      _i985.PostConfirmChangeLocationRequest(
          gh<_i1037.ConfirmChangeLocationRepository>()));
  gh.factory<_i544.GetCheckFilesByTrackId>(
      () => _i544.GetCheckFilesByTrackId(gh<_i273.CheckFilesRepository>()));
  gh.factory<_i568.GetTicketsByUserId>(
      () => _i568.GetTicketsByUserId(gh<_i562.TicketsRepository>()));
  gh.factory<_i1035.PostRateById>(
      () => _i1035.PostRateById(gh<_i432.RateRepository>()));
  gh.lazySingleton<_i62.PostAvailabilityDatesRepository>(() =>
      _i319.PostAvailabilityDatesRepositoryImpl(
          dataSource: gh<_i161.PostAvailabilityDatesRemoteDatasource>()));
  gh.factory<_i1029.RateBloc>(() => _i1029.RateBloc(gh<_i1035.PostRateById>()));
  gh.factory<_i556.GetAddressByLatAndLong>(
      () => _i556.GetAddressByLatAndLong(gh<_i485.AddressRepository>()));
  gh.factory<_i596.SwapHistoryBloc>(
      () => _i596.SwapHistoryBloc(gh<_i463.GetSwapHistoryById>()));
  gh.factory<_i426.PostTakeCarById>(
      () => _i426.PostTakeCarById(gh<_i641.TakeRepository>()));
  gh.factory<_i754.PostAboutCar>(
      () => _i754.PostAboutCar(gh<_i682.PostAboutCarRepository>()));
  gh.factory<_i194.PostChangeLocationRequest>(() =>
      _i194.PostChangeLocationRequest(gh<_i247.ChangeLocationRepository>()));
  gh.factory<_i669.GetTicketMessagesByTicketId>(() =>
      _i669.GetTicketMessagesByTicketId(gh<_i864.TicketMessagesRepository>()));
  gh.factory<_i463.GetSwapHistoryById>(
      () => _i463.GetSwapHistoryById(gh<_i498.SwapHistoryRepository>()));
  gh.lazySingleton<_i340.WithdrawOperationRepository>(() =>
      _i1016.WithdrawOperationRepositoryImpl(
          datasource: gh<_i243.WithdrawOperationRemoteDatasource>()));
  gh.factory<_i991.SeenNotificationById>(
      () => _i991.SeenNotificationById(gh<_i718.SeenNotificationRepository>()));
  gh.factory<_i216.GetAdByTrackId>(
      () => _i216.GetAdByTrackId(gh<_i9.CarAdRepository>()));
  gh.lazySingleton<_i944.GetCardsRepository>(() => _i238.GetCardsRepositoryImpl(
      datasource: gh<_i719.GetCardsRemoteDatasource>()));
  gh.factory<_i520.SwapLiveBloc>(
      () => _i520.SwapLiveBloc(gh<_i940.GetSwapLiveById>()));
  gh.factory<_i158.GetAreas>(() => _i158.GetAreas(gh<_i728.AreasRepository>()));
  gh.lazySingleton<_i346.SearchAdsRepository>(() =>
      _i508.SearchAdsRepositoryImpl(
          dataSource: gh<_i786.SearchAdsRemoteDatasource>()));
  gh.lazySingleton<_i641.TakeRepository>(() =>
      _i526.TakeRepositoryImpl(datasource: gh<_i445.TakeRemoteDatasource>()));
  gh.factory<_i925.CheckFilesBloc>(
      () => _i925.CheckFilesBloc(gh<_i544.GetCheckFilesByTrackId>()));
  gh.factory<_i722.PatchUpdateUserDriversLisence>(() =>
      _i722.PatchUpdateUserDriversLisence(
          gh<_i1031.UpdateUserImageRepository>()));
  gh.factory<_i238.PatchUpdateUserImage>(
      () => _i238.PatchUpdateUserImage(gh<_i1031.UpdateUserImageRepository>()));
  gh.factory<_i661.GetCarModels>(
      () => _i661.GetCarModels(gh<_i1005.CarModelRepository>()));
  gh.lazySingleton<_i376.PaymentRepository>(() => _i210.PaymentRepositoryImpl(
      datasource: gh<_i983.PaymentRemoteDatasource>()));
  gh.factory<_i783.CarAdBloc>(
      () => _i783.CarAdBloc(gh<_i216.GetAdByTrackId>()));
  return getIt;
}
