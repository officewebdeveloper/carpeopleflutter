import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/car_detail/presentation/bloc/ad_prices_and_comments_bloc.dart';
import '../../features/car_detail/presentation/bloc/bookmark_ad_bloc.dart';
import '../../features/car_detail/presentation/cubit/car_photo_index_cubit.dart';
import '../../features/chat/domain/repositories/chats_repository.dart';
import '../../features/chat/presentation/bloc/chats_bloc.dart';
import '../../features/chat/presentation/cubit/chatting_with_cubit.dart';
import '../../features/home/presentation/bloc/ads_list_bloc.dart';
import '../../features/home/presentation/bloc/car_ad_bloc.dart';
import '../../features/home/presentation/bloc/search_ads_bloc.dart';
import '../../features/home/presentation/cubit/car_sort_by_cubit.dart';
import '../../features/home/presentation/cubit/default_calculate_car_cubit.dart';
import '../../features/home/presentation/cubit/filter_cubits/filter_availability_date_cubit.dart';
import '../../features/home/presentation/cubit/filter_cubits/filter_car_color_cubit.dart';
import '../../features/home/presentation/cubit/filter_cubits/filter_car_fuel_cubit.dart';
import '../../features/home/presentation/cubit/filter_cubits/filter_car_kilometer_cubit.dart';
import '../../features/home/presentation/cubit/filter_cubits/filter_car_seats_cubit.dart';
import '../../features/home/presentation/cubit/filter_cubits/filter_car_type_cubit.dart';
import '../../features/home/presentation/cubit/filter_cubits/filter_cylinders_cubit.dart';
import '../../features/home/presentation/cubit/filter_cubits/filter_from_date_cubit.dart';
import '../../features/home/presentation/cubit/filter_cubits/filter_to_date_cubit.dart';
import '../../features/home/presentation/cubit/filter_cubits/filter_year_cubit.dart';
import '../../features/home/presentation/cubit/filter_items_cubit.dart';
import '../../features/home/presentation/cubit/home_search_cubit.dart';
import '../../features/home/presentation/cubit/home_search_text_cubit.dart';
import '../../features/home/presentation/cubit/home_search_toggle_cubit.dart';
import '../../features/login/presentation/cubit/phone_login_step_cubit.dart';
import '../../features/my_ads/presentation/bloc/delete_ad_bloc.dart';
import '../../features/my_ads/presentation/bloc/my_ads_bloc.dart';
import '../../features/my_ads/presentation/bloc/my_ads_list_bloc.dart';
import '../../features/my_ads/presentation/cubit/my_ads_list_cubit.dart';
import '../../features/nav_manager/presentation/cubit/nav_manager_cubit.dart';
import '../../features/nav_manager/presentation/cubit/notification_cubit.dart';
import '../../features/new_car/presentation/bloc/new_add_blocs/start_ad_bloc.dart';
import '../../features/new_car/presentation/cubit/area_cubit.dart';
import '../../features/new_car/presentation/cubit/available_dates_cubit.dart';
import '../../features/new_car/presentation/cubit/car_details/car_detail_color_cubit.dart';
import '../../features/new_car/presentation/cubit/car_details/car_detail_cylinders_cubit.dart';
import '../../features/new_car/presentation/cubit/car_details/car_detail_fuel_cubit.dart';
import '../../features/new_car/presentation/cubit/car_details/car_detail_kilometer_cubit.dart';
import '../../features/new_car/presentation/cubit/car_details/car_detail_seats_cubit.dart';
import '../../features/new_car/presentation/cubit/car_details/car_detail_type_cubit.dart';
import '../../features/new_car/presentation/cubit/car_details/car_detail_year_cubit.dart';
import '../../features/new_car/presentation/cubit/media_cubits/media_picker_locked.dart';
import '../../features/new_car/presentation/cubit/pickup_location_cubit.dart';
import '../../features/new_car/presentation/cubit/selected_car_brand_cubit.dart';
import '../../features/new_car/presentation/cubit/selected_car_model_cubit.dart';
import '../../features/new_car/presentation/cubit/time_picker_cubit.dart';
import '../../features/notifications/presentation/bloc/notifications_bloc.dart';
import '../../features/payment/presentation/bloc/card_operation_bloc.dart';
import '../../features/payment/presentation/bloc/cards_bloc.dart';
import '../../features/payment/presentation/bloc/payment_bloc.dart';
import '../../features/payment/presentation/bloc/payment_operation_bloc.dart';
import '../../features/payment/presentation/cubit/select_card_cubit.dart';
import '../../features/profile/presentation/bloc/bookmarked_ads_list_bloc.dart';
import '../../features/profile/presentation/bloc/comments_bloc.dart';
import '../../features/profile/presentation/bloc/get_user_info_bloc.dart';
import '../../features/profile/presentation/bloc/other_user_info_bloc.dart';
import '../../features/profile/presentation/bloc/update_user_image_bloc.dart';
import '../../features/profile/presentation/bloc/user_ads_list_bloc.dart';
import '../../features/profile/presentation/cubit/edit_profile_image_cubit.dart';
import '../../features/profile/presentation/cubit/update_driver_license_cubit.dart';
import '../../features/profile/presentation/cubit/update_profile_cubit.dart';
import '../../features/support/presentation/bloc/send_ticket_bloc.dart';
import '../../features/support/presentation/bloc/tickets_bloc.dart';
import '../../features/swap/presentation/bloc/get_swap_requests_bloc.dart';
import '../../features/swap/presentation/bloc/send_swap_request_bloc.dart';
import '../../features/swap/presentation/bloc/swap_dates_bloc.dart';
import '../../features/swap/presentation/bloc/swap_live_bloc.dart';
import '../../features/swap/presentation/bloc/swap_operation_bloc.dart';
import '../../features/swap/presentation/cubit/swap_req_date_cubit.dart';
import '../../features/swap_detail/presentation/bloc/location_operation_bloc.dart';
import '../../features/swap_detail/presentation/bloc/rate_bloc.dart';
import '../../features/swap_detail/presentation/bloc/rates_bloc.dart';
import '../../features/swap_detail/presentation/bloc/swap_bloc.dart';
import '../../features/swap_detail/presentation/bloc/take_operation_bloc.dart';
import '../../features/swap_detail/presentation/bloc/time_operation_bloc.dart';
import '../../injectable.dart';
import '../cubit/locale_cubit.dart';

class CustomMultiBlocProvider extends StatelessWidget {
  final Widget child;
  const CustomMultiBlocProvider({
    Key? key,
    required this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<NavManagerCubit>(
          create: (context) => NavManagerCubit(),
        ),
        BlocProvider<CarPhotoIndexCubit>(
          create: (context) => CarPhotoIndexCubit(),
        ),
        BlocProvider<HomeSearchTextCubit>(
          create: (context) => HomeSearchTextCubit(),
        ),
        BlocProvider<TicketsBloc>(
          create: (context) => getIt.get<TicketsBloc>(),
        ),
        BlocProvider<SwapDatesBloc>(
          create: (context) => getIt.get<SwapDatesBloc>(),
        ),
        BlocProvider<SwapOperationBloc>(
          create: (context) => getIt.get<SwapOperationBloc>(),
        ),
        BlocProvider<PaymentOperationBloc>(
          create: (context) => getIt.get<PaymentOperationBloc>(),
        ),
        BlocProvider<PaymentBloc>(
          create: (context) => getIt.get<PaymentBloc>(),
        ),
        BlocProvider<NotificationsCubit>(
          create: (context) => NotificationsCubit(),
        ),
        BlocProvider<CommentsBloc>(
          create: (context) => CommentsBloc(),
        ),
        BlocProvider<RatesBloc>(
          create: (context) => RatesBloc(),
        ),
        BlocProvider<RateBloc>(
          create: (context) => getIt.get<RateBloc>(),
        ),
        BlocProvider<UpdateDriverLicenseCubit>(
          create: (context) => UpdateDriverLicenseCubit(),
        ),
        BlocProvider<GetSwapRequestsBloc>(
          create: (context) => getIt.get<GetSwapRequestsBloc>(),
        ),
        BlocProvider<MediaPickerLocked>(
          create: (context) => MediaPickerLocked(),
        ),
        BlocProvider<ChatsBloc>(
          create: (context) => ChatsBloc(getIt.get<ChatsRepository>()),
        ),
        BlocProvider<HomeSearchToggleCubit>(
          create: (context) => HomeSearchToggleCubit(),
        ),
        BlocProvider<SelectCardCubit>(
          create: (context) => SelectCardCubit(),
        ),
        BlocProvider<HomeSearchCubit>(
          create: (context) => HomeSearchCubit(),
        ),
        BlocProvider<AreaCubit>(
          create: (context) => AreaCubit(),
        ),
        BlocProvider<AvailableDatesCubit>(
          create: (context) => AvailableDatesCubit(),
        ),
        BlocProvider<PhoneLoginStepCubit>(
          create: (context) => PhoneLoginStepCubit(),
        ),
        BlocProvider<ChattingWithCubit>(
          create: (context) => ChattingWithCubit(),
        ),
        BlocProvider<SwapReqDateCubit>(
          create: (context) => SwapReqDateCubit(),
        ),
        BlocProvider<MyAdsListCubit>(
          create: (context) => MyAdsListCubit(),
        ),
        BlocProvider<EditProfileImageCubit>(
          create: (context) => EditProfileImageCubit(),
        ),
        BlocProvider<SendTicketBloc>(
          create: (context) => getIt.get<SendTicketBloc>(),
        ),
        BlocProvider<LocaleCubit>(
          create: (context) => LocaleCubit(),
        ),
        BlocProvider<DeleteAdBloc>(
          create: (context) => getIt.get<DeleteAdBloc>(),
        ),
        BlocProvider<DefaultCalculateCarCubit>(
          create: (context) => DefaultCalculateCarCubit(),
        ),
        BlocProvider<CarSortByCubit>(
          create: (context) => CarSortByCubit(),
        ),
        BlocProvider<MyAdsListBloc>(
          create: (context) => getIt.get<MyAdsListBloc>(),
        ),
        BlocProvider<MyAdsBloc>(
          create: (context) => MyAdsBloc(),
        ),
        BlocProvider<AdsListBloc>(
          create: (context) => getIt.get<AdsListBloc>(),
        ),
        BlocProvider<SearchAdsBloc>(
          create: (context) => getIt.get<SearchAdsBloc>(),
        ),
        BlocProvider<FilterItemsCubit>(
          create: (context) => FilterItemsCubit(),
        ),
        BlocProvider<AdPricesAndCommentsBloc>(
          create: (context) => getIt.get<AdPricesAndCommentsBloc>(),
        ),
        BlocProvider<TimePickerCubit>(
          create: (context) => TimePickerCubit(),
        ),
        BlocProvider<PickupLocationCubit>(
          create: (context) => PickupLocationCubit(),
        ),
        BlocProvider<SelectedCarBrandCubit>(
          create: (context) => SelectedCarBrandCubit(),
        ),
        BlocProvider<SelectedCarModelCubit>(
          create: (context) => SelectedCarModelCubit(),
        ),
        BlocProvider<StartAdBloc>(
          create: (context) => getIt.get<StartAdBloc>(),
        ),
        BlocProvider<CarAdBloc>(
          create: (context) => getIt.get<CarAdBloc>(),
        ),
        BlocProvider<CardOperationBloc>(
          create: (context) => getIt.get<CardOperationBloc>(),
        ),
        BlocProvider<CardsBloc>(
          create: (context) => getIt.get<CardsBloc>(),
        ),
        BlocProvider<UpdateUserImageBloc>(
          create: (context) => getIt.get<UpdateUserImageBloc>(),
        ),
        BlocProvider<GetUserInfoBloc>(
          create: (context) => getIt.get<GetUserInfoBloc>(),
        ),
        BlocProvider<OtherUserInfoBloc>(
          create: (context) => getIt.get<OtherUserInfoBloc>(),
        ),
        BlocProvider<UpdateProfileCubit>(
          create: (context) => UpdateProfileCubit(),
        ),
        BlocProvider<UserAdsListBloc>(
          create: (context) => getIt.get<UserAdsListBloc>(),
        ),
        BlocProvider<BookmarkAdBloc>(
          create: (context) => getIt.get<BookmarkAdBloc>(),
        ),
        BlocProvider<BookmarkedAdsListBloc>(
          create: (context) => getIt.get<BookmarkedAdsListBloc>(),
        ),
        BlocProvider<FilterCarTypeCubit>(
          create: (context) => FilterCarTypeCubit(),
        ),
        BlocProvider<FilterCylindersCubit>(
          create: (context) => FilterCylindersCubit(),
        ),
        BlocProvider<FilterCarColorCubit>(
          create: (context) => FilterCarColorCubit(),
        ),
        BlocProvider<FilterCarSeatsCubit>(
          create: (context) => FilterCarSeatsCubit(),
        ),
        BlocProvider<FilterYearCubit>(
          create: (context) => FilterYearCubit(),
        ),
        BlocProvider<FilterKilometerCubit>(
          create: (context) => FilterKilometerCubit(),
        ),
        BlocProvider<FilterCarFuelCubit>(
          create: (context) => FilterCarFuelCubit(),
        ),
        BlocProvider<FilterFromDateCubit>(
          create: (context) => FilterFromDateCubit(),
        ),
        BlocProvider<FilterToDateCubit>(
          create: (context) => FilterToDateCubit(),
        ),
        BlocProvider<FilterAvailabilityDateCubit>(
          create: (context) => FilterAvailabilityDateCubit(),
        ),
        BlocProvider<CarDetailTypeCubit>(
          create: (context) => CarDetailTypeCubit(),
        ),
        BlocProvider<CarDetailCylindersCubit>(
          create: (context) => CarDetailCylindersCubit(),
        ),
        BlocProvider<CarDetailColorCubit>(
          create: (context) => CarDetailColorCubit(),
        ),
        BlocProvider<CarDetailSeatsCubit>(
          create: (context) => CarDetailSeatsCubit(),
        ),
        BlocProvider<CarDetailKilometerCubit>(
          create: (context) => CarDetailKilometerCubit(),
        ),
        BlocProvider<CarDetailFuelCubit>(
          create: (context) => CarDetailFuelCubit(),
        ),
        BlocProvider<CarDetailYearCubit>(
          create: (context) => CarDetailYearCubit(),
        ),
        BlocProvider<SendSwapRequestBloc>(
          create: (context) => getIt.get<SendSwapRequestBloc>(),
        ),
        BlocProvider<LocationOperationBloc>(
          create: (context) => getIt.get<LocationOperationBloc>(),
        ),
        BlocProvider<TimeOperationBloc>(
          create: (context) => getIt.get<TimeOperationBloc>(),
        ),
        BlocProvider<SwapLiveBloc>(
          create: (context) => getIt.get<SwapLiveBloc>(),
        ),
        BlocProvider<TakeOperationBloc>(
          create: (context) => getIt.get<TakeOperationBloc>(),
        ),
        BlocProvider<SwapBloc>(
          create: (context) => getIt.get<SwapBloc>(),
        ),
        BlocProvider<NotificationsBloc>(
          create: (context) => getIt.get<NotificationsBloc>(),
        ),
      ],
      child: child,
    );
  }
}
