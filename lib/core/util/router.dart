import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/car_detail/presentation/bloc/areas_bloc.dart';
import '../../features/car_detail/presentation/bloc/car_classes_bloc.dart';
import '../../features/car_detail/presentation/bloc/more_cars_bloc.dart';
import '../../features/car_detail/presentation/pages/car_classes_page.dart';
import '../../features/car_detail/presentation/pages/car_condition_page.dart';
import '../../features/car_detail/presentation/pages/car_detail_page.dart';
import '../../features/car_detail/presentation/pages/car_photos_page.dart';
import '../../features/car_detail/presentation/pages/comments_page.dart';
import '../../features/car_detail/presentation/pages/more_cars_page.dart';
import '../../features/car_detail/presentation/pages/shared_car_detail_page.dart';
import '../../features/chat/data/models/chat_data_model.dart';
import '../../features/chat/domain/repositories/message_repository.dart';
import '../../features/chat/presentation/bloc/messages_bloc.dart';
import '../../features/chat/presentation/pages/chat_page.dart';
import '../../features/chat/presentation/pages/chats_page.dart';
import '../../features/home/domain/entities/car_ad.dart';
import '../../features/home/presentation/cubit/temp_filters_cubit.dart';
import '../../features/home/presentation/pages/filter_page.dart';
import '../../features/intro_carousel/presentation/pages/intro_carousel_page.dart';
import '../../features/language/presentation/pages/select_language_page.dart';
import '../../features/login/presentation/bloc/complete_user_signup_bloc.dart';
import '../../features/login/presentation/bloc/confirm_otp_code_bloc.dart';
import '../../features/login/presentation/bloc/send_sms_code_bloc.dart';
import '../../features/login/presentation/cubit/is_send_again_active_cubit.dart';
import '../../features/login/presentation/cubit/login_validation_code_timer_cubit.dart';
import '../../features/login/presentation/cubit/phone_number_cubit.dart';
import '../../features/login/presentation/pages/phone_login_page.dart';
import '../../features/map/presentation/bloc/user_address_bloc.dart';
import '../../features/map/presentation/pages/pick_location_page.dart';
import '../../features/map/presentation/pages/view_location_page.dart';
import '../../features/my_ads/data/models/tag_model.dart';
import '../../features/nav_manager/presentation/pages/nav_manager.dart';
import '../../features/new_car/presentation/bloc/get_car_brands_bloc.dart';
import '../../features/new_car/presentation/bloc/get_car_models_bloc.dart';
import '../../features/new_car/presentation/bloc/new_add_blocs/check_files_bloc.dart';
import '../../features/new_car/presentation/bloc/select_car_brand_bloc.dart';
import '../../features/new_car/presentation/cubit/car_condition_cubit.dart';
import '../../features/new_car/presentation/cubit/car_details/car_detail_interior_color_cubit.dart';
import '../../features/new_car/presentation/cubit/extra_text_cubit.dart';
import '../../features/new_car/presentation/cubit/media_cubits/back_picture_cubit.dart';
import '../../features/new_car/presentation/cubit/media_cubits/back_seat_picture_cubit.dart';
import '../../features/new_car/presentation/cubit/media_cubits/car_video_cubit.dart';
import '../../features/new_car/presentation/cubit/media_cubits/front_picture_cubit.dart';
import '../../features/new_car/presentation/cubit/media_cubits/front_seat_picture_cubit.dart';
import '../../features/new_car/presentation/cubit/media_cubits/left_side_picture_cubit.dart';
import '../../features/new_car/presentation/cubit/media_cubits/main_picture_cubit.dart';
import '../../features/new_car/presentation/cubit/media_cubits/right_side_picture_cubit.dart';
import '../../features/new_car/presentation/cubit/media_cubits/wheel_picture_cubit.dart';
import '../../features/new_car/presentation/cubit/new_car_step_cubit.dart';
import '../../features/new_car/presentation/cubit/third_step_cubit.dart';
import '../../features/new_car/presentation/pages/new_car_page.dart';
import '../../features/new_car/presentation/pages/select_area_page.dart';
import '../../features/new_car/presentation/pages/select_brand_page.dart';
import '../../features/notifications/presentation/pages/swap_live_review_page.dart';
import '../../features/notifications/presentation/pages/swap_request_review_page.dart';
import '../../features/payment/presentation/bloc/withdraws_bloc.dart';
import '../../features/payment/presentation/pages/my_cards_page.dart';
import '../../features/payment/presentation/pages/payment_page.dart';
import '../../features/payment/presentation/pages/withdraw_page.dart';
import '../../features/profile/domain/entities/user.dart';
import '../../features/profile/presentation/bloc/edit_user_info_bloc.dart';
import '../../features/profile/presentation/bloc/swap_history_bloc.dart';
import '../../features/profile/presentation/pages/bookmarked_cars_page.dart';
import '../../features/profile/presentation/pages/chat_profile_page.dart';
import '../../features/profile/presentation/pages/edit_profile_page.dart';
import '../../features/profile/presentation/pages/swapped_cars_page.dart';
import '../../features/profile/presentation/pages/view_profile_page.dart';
import '../../features/settings/presentation/bloc/faqs_list_bloc.dart';
import '../../features/settings/presentation/pages/faq_page.dart';
import '../../features/settings/presentation/pages/privacy_policy_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../../features/settings/presentation/pages/terms_and_conditions_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/support/presentation/bloc/ticket_messages_bloc.dart';
import '../../features/support/presentation/pages/new_ticket_page.dart';
import '../../features/support/presentation/pages/support_chat_page.dart';
import '../../features/support/presentation/pages/support_page.dart';
import '../../features/swap/presentation/cubit/swap_req_step_cubit.dart';
import '../../features/swap/presentation/pages/swap_received_page.dart';
import '../../features/swap/presentation/pages/swap_request_page.dart';
import '../../features/swap_detail/presentation/pages/swap_detail_page.dart';
import '../../injectable.dart';
import '../app_constants/app_consts.dart';
import 'app_util.dart';

Route<dynamic>? generateRoutes(RouteSettings settings) {
  if (kIsAndroid) {
    try {
      if (settings.name!.contains('viewCarDetail')) {
        var id = settings.name!.split('?')[1];
        return MaterialPageRoute(builder: (context) => SplashPage(id: id));
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
      return MaterialPageRoute(
        builder: (_) => const SplashPage(),
        settings: settings,
      );
    }
  }

  switch (settings.name) {
    case SplashPage.routeName:
      return kIsIOS
          ? CupertinoPageRoute(
              builder: (_) => const SplashPage(),
              settings: settings,
            )
          : MaterialPageRoute(
              builder: (_) => const SplashPage(),
              settings: settings,
            );
    case NavManager.routeName:
      return CupertinoPageRoute(
        builder: (_) => const NavManager(),
        settings: settings,
      );
    case ChatProfilePage.routeName:
      return CupertinoPageRoute(
        builder: (_) => const ChatProfilePage(),
        settings: settings,
      );
    case FilterPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => BlocProvider<TempFiltersCubit>(
          create: (context) => TempFiltersCubit(),
          child: const FilterPage(),
        ),
        settings: settings,
      );
    case IntroCarouselPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => const IntroCarouselPage(),
        settings: settings,
      );
    case NewCarPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => MultiBlocProvider(
          providers: [
            BlocProvider<MainPictureCubit>(
              create: (context) => MainPictureCubit(),
            ),
            BlocProvider<FrontPictureCubit>(
              create: (context) => FrontPictureCubit(),
            ),
            BlocProvider<BackPictureCubit>(
              create: (context) => BackPictureCubit(),
            ),
            BlocProvider<LeftSidePictureCubit>(
              create: (context) => LeftSidePictureCubit(),
            ),
            BlocProvider<RightSidePictureCubit>(
              create: (context) => RightSidePictureCubit(),
            ),
            BlocProvider<FrontSeatPictureCubit>(
              create: (context) => FrontSeatPictureCubit(),
            ),
            BlocProvider<BackSeatPictureCubit>(
              create: (context) => BackSeatPictureCubit(),
            ),
            BlocProvider<WheelPictureCubit>(
              create: (context) => WheelPictureCubit(),
            ),
            BlocProvider<CarVideoCubit>(
              create: (context) => CarVideoCubit(),
            ),
            BlocProvider<NewCarStepCubit>(
              create: (context) => NewCarStepCubit(),
            ),
            BlocProvider<CheckFilesBloc>(
              create: (context) => getIt.get<CheckFilesBloc>(),
            ),
            BlocProvider<CarConditionCubit>(
              create: (context) => CarConditionCubit(),
            ),
            BlocProvider<ExtraTextCubit>(
              create: (context) => ExtraTextCubit(),
            ),
            BlocProvider<ThirdStepCubit>(
              create: (context) => ThirdStepCubit(),
            ),
            BlocProvider<CarDetailInteriorColorCubit>(
              create: (context) => CarDetailInteriorColorCubit(),
            ),
          ],
          child: const NewCarPage(),
        ),
        settings: settings,
      );
    case CarDetailPage.routeName:
      return CupertinoPageRoute(
        builder: (_) {
          final items = settings.arguments as List<Object?>;
          CarAd? carAd = items[0] as CarAd?;
          TagModel? infoTag = items[1] as TagModel?;
          bool? isFromReceivedPage = items[2] as bool?;
          return CarDetailPage(
            carAd: carAd,
            infoTag: infoTag,
            isFromReceivedPage: isFromReceivedPage,
          );
        },
        settings: settings,
      );
    case CarClassesPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => BlocProvider<CarClassesBloc>(
          create: (context) => getIt.get<CarClassesBloc>(),
          child: const CarClassesPage(),
        ),
        settings: settings,
      );
    case CarPhotosPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => const CarPhotosPage(),
        settings: settings,
      );
    case CommentsPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => CommentsPage(userId: settings.arguments as String),
        settings: settings,
      );
    case SwapRequestPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => BlocProvider<SwapRequestStepCubit>(
          create: (context) => SwapRequestStepCubit(),
          child: const SwapRequestPage(),
        ),
        settings: settings,
      );
    case NewTicketPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => const NewTicketPage(),
        settings: settings,
      );
    case SwapReceivedPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => const SwapReceivedPage(),
        settings: settings,
      );
    case SelectAreaPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => BlocProvider<AreasBloc>(
          create: (context) => AreasBloc(),
          child: const SelectAreaPage(),
        ),
        settings: settings,
      );
    case SwapDetailPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => const SwapDetailPage(),
        settings: settings,
      );
    case ChatsPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => const ChatsPage(),
        settings: settings,
      );
    case PickLocationPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => BlocProvider<UserAddressBloc>(
          create: (context) => getIt.get<UserAddressBloc>(),
          child: const PickLocationPage(),
        ),
        settings: settings,
      );
    case ViewProfilePage.routeName:
      return CupertinoPageRoute(
        builder: (_) => ViewProfilePage(user: settings.arguments as User?),
        settings: settings,
      );
    case CarConditionPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => CarConditionPage(),
        settings: settings,
      );
    case PhoneLoginPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => MultiBlocProvider(
          providers: [
            BlocProvider<IsSendAgainActiveCubit>(
              create: (context) => IsSendAgainActiveCubit(),
            ),
            BlocProvider<LoginValidationCodeTimerCubit>(
              create: (context) => LoginValidationCodeTimerCubit(),
            ),
            BlocProvider<PhoneNumberCubit>(
              create: (context) => PhoneNumberCubit(),
            ),
            BlocProvider<SendSmsCodeBloc>(
              create: (context) => getIt.get<SendSmsCodeBloc>(),
            ),
            BlocProvider<ConfirmOtpCodeBloc>(
              create: (context) => getIt.get<ConfirmOtpCodeBloc>(),
            ),
            BlocProvider<CompleteUserSignupBloc>(
              create: (context) => getIt.get<CompleteUserSignupBloc>(),
            ),
          ],
          child: const PhoneLoginPage(),
        ),
        settings: settings,
      );
    case ChatPage.routeName:
      return CupertinoPageRoute(
        builder: (_) {
          ChatDataModel? chatData;
          if (settings.arguments != null) {
            chatData = settings.arguments as ChatDataModel?;
          }

          return BlocProvider(
            create: (context) => MessagesBloc(
              getIt.get<MessageRepository>(),
              chatId: chatData?.chatId ?? "",
            ),
            child: ChatPage(
              chatData: chatData,
            ),
          );
        },
        settings: settings,
      );
    case SettingsPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => const SettingsPage(),
        settings: settings,
      );
    case EditProfilePage.routeName:
      return CupertinoPageRoute(
        builder: (_) => MultiBlocProvider(
          providers: [
            BlocProvider<EditUserInfoBloc>(
              create: (context) => getIt.get<EditUserInfoBloc>(),
            ),
          ],
          child: const EditProfilePage(),
        ),
        settings: settings,
      );
    case ViewLocationPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => const ViewLocationPage(),
        settings: settings,
      );
    case SelectLanguagePage.routeName:
      return CupertinoPageRoute(
        builder: (_) => const SelectLanguagePage(),
        settings: settings,
      );
    case MoreCarsPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => BlocProvider<MoreCarsBloc>(
          create: (context) => getIt.get<MoreCarsBloc>(),
          child: const MoreCarsPage(),
        ),
        settings: settings,
      );
    case BookmarkedCarsPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => const BookmarkedCarsPage(),
        settings: settings,
      );
    case SwapRequestReviewPage.routeName:
      return CupertinoPageRoute(
        builder: (_) {
          final swapId = settings.arguments as String;
          return SwapRequestReviewPage(swapId: swapId);
        },
        settings: settings,
      );
    case SwapLiveReviewPage.routeName:
      return CupertinoPageRoute(
        builder: (_) {
          final swapId = settings.arguments as String;
          return SwapLiveReviewPage(swapId: swapId);
        },
        settings: settings,
      );
    case SwappedCarsPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => BlocProvider<SwapHistoryBloc>(
          create: (context) => getIt.get<SwapHistoryBloc>(),
          child: const SwappedCarsPage(),
        ),
        settings: settings,
      );
    case SupportPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => const SupportPage(),
        settings: settings,
      );
    case SupportChatPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => BlocProvider<TicketMessagesBloc>(
          create: (context) => getIt.get<TicketMessagesBloc>(),
          child: const SupportChatPage(),
        ),
        settings: settings,
      );
    case FaqPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => BlocProvider<FaqsListBloc>(
          create: (context) => getIt.get<FaqsListBloc>(),
          child: const FaqPage(),
        ),
        settings: settings,
      );
    case MyCardsPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => const MyCardsPage(),
        settings: settings,
      );
    case WithdrawPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => MultiBlocProvider(
          providers: [
            BlocProvider<WithdrawsBloc>(
              create: (context) => getIt.get<WithdrawsBloc>(),
            ),
          ],
          child: const WithdrawPage(),
        ),
        settings: settings,
      );
    case PaymentPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => const PaymentPage(),
        settings: settings,
      );
    case SelectBrandPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => MultiBlocProvider(
          providers: [
            BlocProvider<GetCarBrandsBloc>(
              create: (context) => getIt.get<GetCarBrandsBloc>(),
            ),
            BlocProvider<GetCarModelsBloc>(
              create: (context) => getIt.get<GetCarModelsBloc>(),
            ),
            BlocProvider<SelectCarBrandBloc>(
              create: (context) => SelectCarBrandBloc(),
            )
          ],
          child: const SelectBrandPage(),
        ),
        settings: settings,
      );
    case PrivacyPolicyPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => const PrivacyPolicyPage(),
        settings: settings,
      );
    case TermsAndConditionsPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => const TermsAndConditionsPage(),
        settings: settings,
      );
    case SharedCarDetailPage.routeName:
      return CupertinoPageRoute(
        builder: (_) => const SharedCarDetailPage(),
        settings: settings,
      );
    default:
      return null;
  }
}

// Route<dynamic>? generateIOSRoutes(RouteSettings settings) {
//   switch (settings.name) {
//     case SplashPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const SplashPage(),
//         settings: settings,
//       );
//     case ChatProfilePage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const ChatProfilePage(),
//         settings: settings,
//       );
//     case SharedCarDetailPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const SharedCarDetailPage(),
//         settings: settings,
//       );
//     case NavManager.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const NavManager(),
//         settings: settings,
//       );
//     case IntroCarouselPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const IntroCarouselPage(),
//         settings: settings,
//       );
//     case FilterPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const FilterPage(),
//         settings: settings,
//       );
//     case NewCarPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const NewCarPage(),
//         settings: settings,
//       );
//     case CarDetailPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const CarDetailPage(),
//         settings: settings,
//       );
//     case SelectAreaPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const SelectAreaPage(),
//         settings: settings,
//       );
//     case CarClassesPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const CarClassesPage(),
//         settings: settings,
//       );
//     case CarConditionPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => CarConditionPage(),
//         settings: settings,
//       );
//     case CarPhotosPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const CarPhotosPage(),
//         settings: settings,
//       );
//     case CommentsPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const CommentsPage(),
//         settings: settings,
//       );
//     case SwapRequestPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const SwapRequestPage(),
//         settings: settings,
//       );
//     case SwapReceivedPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const SwapReceivedPage(),
//         settings: settings,
//       );
//     case SwapDetailPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const SwapDetailPage(),
//         settings: settings,
//       );
//     case ChatsPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const ChatsPage(),
//         settings: settings,
//       );
//     case PickLocationPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => BlocProvider<UserAddressBloc>(
//           create: (context) => getIt.get<UserAddressBloc>(),
//           child: const PickLocationPage(),
//         ),
//         settings: settings,
//       );
//     case ViewProfilePage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const ViewProfilePage(),
//         settings: settings,
//       );
//     case PhoneLoginPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const PhoneLoginPage(),
//         settings: settings,
//       );
//     case ChatPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) {
//           final chatData = settings.arguments as ChatDataModel?;
//           return BlocProvider(
//             create: (context) => MessagesBloc(
//               getIt.get<MessageRepository>(),
//               chatId: chatData!.chatId,
//             ),
//             child: ChatPage(
//               chatData: chatData,
//             ),
//           );
//         },
//         settings: settings,
//       );
//     case SettingsPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const SettingsPage(),
//         settings: settings,
//       );
//     case EditProfilePage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const EditProfilePage(),
//         settings: settings,
//       );
//     case ViewLocationPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const ViewLocationPage(),
//         settings: settings,
//       );
//     case SelectLanguagePage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const SelectLanguagePage(),
//         settings: settings,
//       );
//     case MoreCarsPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const MoreCarsPage(),
//         settings: settings,
//       );
//     case BookmarkedCarsPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => BookmarkedCarsPage(),
//         settings: settings,
//       );
//     case SwappedCarsPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const SwappedCarsPage(),
//         settings: settings,
//       );
//     case SupportPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const SupportPage(),
//         settings: settings,
//       );
//     case SupportChatPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const SupportChatPage(),
//         settings: settings,
//       );
//     case FaqPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const FaqPage(),
//         settings: settings,
//       );
//     case MyCardsPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const MyCardsPage(),
//         settings: settings,
//       );
//     case WithdrawPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const WithdrawPage(),
//         settings: settings,
//       );
//     case PaymentPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const PaymentPage(),
//         settings: settings,
//       );
//     case SelectBrandPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const SelectBrandPage(),
//         settings: settings,
//       );
//     case PrivacyPolicyPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const PrivacyPolicyPage(),
//         settings: settings,
//       );
//     case TermsAndConditionsPage.routeName:
//       return CupertinoPageRoute(
//         builder: (_) => const TermsAndConditionsPage(),
//         settings: settings,
//       );
//     default:
//       return null;
//   }
// }
