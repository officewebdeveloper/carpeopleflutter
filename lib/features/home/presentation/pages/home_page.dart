import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../core/util/app_util.dart';
import '../../../../core/util/car_detail_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../login/presentation/cubit/phone_login_step_cubit.dart';
import '../../../login/presentation/pages/phone_login_page.dart';
import '../../../my_ads/presentation/bloc/my_ads_list_bloc.dart';
import '../../../nav_manager/presentation/cubit/nav_manager_cubit.dart';
import '../../../new_car/presentation/bloc/new_add_blocs/start_ad_bloc.dart';
import '../../../profile/domain/entities/user.dart';
import '../../../profile/presentation/bloc/get_user_info_bloc.dart';
import '../bloc/ads_list_bloc.dart';
import '../bloc/search_ads_bloc.dart';
import '../cubit/car_sort_by_cubit.dart';
import '../cubit/default_calculate_car_cubit.dart';
import '../cubit/filter_items_cubit.dart';
import '../cubit/home_search_cubit.dart';
import '../cubit/home_search_text_cubit.dart';
import '../cubit/home_search_toggle_cubit.dart';
import '../widgets/sort_bottom_sheet.dart';
import 'filter_page.dart';
import 'home_page.ui.dart';

bool initialAdsListLoad = true;

class HomePage extends StatefulWidget {
  const HomePage({
    Key? key,
    required this.scrollController,
  }) : super(key: key);

  final ScrollController scrollController;

  @override
  State<HomePage> createState() => HomePageController();
}

class HomePageController extends State<HomePage>
    with AutomaticKeepAliveClientMixin {
  TextEditingController? homeSearchController;

  SearchAdsBloc? searchAdsBloc;

  late GetStorageController controller;
  AdsListBloc? adsListBloc;
  AppLocalizations? locale;
  StartAdBloc? startAdBloc;
  ScrollController? scrollController;
  late FocusNode focusNode;

  @override
  void initState() {
    super.initState();
    _initComponent();
  }

  @override
  void dispose() {
    homeSearchController!.dispose();
    scrollController!.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    _initData(context);

    return HomePageView(this);
  }

  void userInfoStateHandler(
    BuildContext context,
    GetUserInfoState userInfoState,
  ) {
    if (userInfoState is GetUserInfoError) {
      if (AppUtil.mapFailureToMessage(context, userInfoState.failure)
          .contains('404')) {
        // TODO: ask about this from backend
        AppUtil.showToast(
          locale!.userDoesNotExist,
        );
        controller.updateIsLoggedIn(false);
        context.read<NavManagerCubit>().changePage(0);
        context.read<PhoneLoginStepCubit>().setStep(1);
        Navigator.of(context).pushNamedAndRemoveUntil(
            PhoneLoginPage.routeName, (Route<dynamic> route) => false);
      }
    }

    if (userInfoState is GetUserInfoLoaded) {
      final User user = userInfoState.user;
      if (user.status == 0) {
        AppUtil.showToast(
          locale!.youAreBannedFromSwappy,
        );
        controller.updateIsLoggedIn(false);
        context.read<NavManagerCubit>().changePage(0);
        context.read<PhoneLoginStepCubit>().setStep(1);
        Navigator.of(context).pushNamedAndRemoveUntil(
            PhoneLoginPage.routeName, (Route<dynamic> route) => false);
      } else {
        controller.updateUserInfo(
          user: user,
        );
      }
    }
  }

  void goToFiltersPage() {
    Navigator.of(context).pushNamed(FilterPage.routeName);
  }

  void onSortButtonTap() {
    showMaterialModalBottomSheet(
      backgroundColor: Colors.transparent,
      context: context,
      builder: (context) => SortBottomSheet(getAds: getAds),
    );
  }

  void onSearchEditingComplete() {
    if (homeSearchController!.text.trim().isNotEmpty) {
      searchAdsBloc!.add(
        PostSearchAdsEvent(
          controller.getUserId,
          homeSearchController!.text.trim(),
          controller.getDefaultCarId,
        ),
      );
      focusNode.unfocus();
    } else {
      focusNode.unfocus();
    }
  }

  void onCancelTap() {
    context.read<HomeSearchToggleCubit>().toggle();
    searchAdsBloc!.add(const ResetSearchAdsEvent());
    focusNode.unfocus();
    homeSearchController!.text = '';
  }

  void _initComponent() {
    homeSearchController = TextEditingController();
    controller = Get.put(GetStorageController());
    scrollController = widget.scrollController;
    focusNode = FocusNode();

    Future.delayed(Duration.zero, () {
      final homeSearchCubit = BlocProvider.of<HomeSearchCubit>(
        context,
        listen: false,
      );

      if (initialAdsListLoad) {
        Map<String, dynamic> filterItems =
            BlocProvider.of<FilterItemsCubit>(context, listen: false).state;

        BlocProvider.of<DefaultCalculateCarCubit>(context, listen: false)
            .setSelectedIndex({
          "index": controller.getDefaultCarIndex,
          "id": controller.getDefaultCarId,
        });

        adsListBloc!.add(GetAdsListEvent(
          controller.getUserId,
          filterItems,
          controller.getDefaultCarId,
          CarDetailUtil.getSortCode(
            BlocProvider.of<CarSortByCubit>(context, listen: false).state,
          ),
        ));

        BlocProvider.of<MyAdsListBloc>(context, listen: false).add(
          GetMyAdsListEvent(
            controller.getUserId,
          ),
        );

        BlocProvider.of<GetUserInfoBloc>(context, listen: false).add(
          GetUserInfoByIdEvent(controller.getUserId),
        );

        initialAdsListLoad = false;
      }

      homeSearchController!.addListener(() {
        BlocProvider.of<HomeSearchTextCubit>(context, listen: false)
            .setText(homeSearchController!.text.trim());
        if (homeSearchController!.text.isNotEmpty) {
          homeSearchCubit.setTrue();
        } else {
          homeSearchCubit.setFalse();
        }
      });
    });

    scrollController!.addListener(_onScroll);
  }

  void getAds() => AppUtil.getAds(context);

  @override
  bool get wantKeepAlive => true;

  void _onScroll() {
    if (AppUtil.isAtBottomOfPage(scrollController!) && adsListBloc!.hasMore) {
      AppUtil.getAds(context, nextPage: true);
    }
  }

  void _initData(BuildContext context) {
    adsListBloc = BlocProvider.of<AdsListBloc>(context, listen: false);
    startAdBloc = BlocProvider.of<StartAdBloc>(context, listen: false);
    searchAdsBloc = BlocProvider.of<SearchAdsBloc>(context, listen: false);
    locale = AppLocalizations.of(context);
  }
}

class HomeIcon extends StatelessWidget {
  const HomeIcon(
    this.icon,
    this.color, {
    Key? key,
  }) : super(key: key);

  final String icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      icon,
      color: color,
      width: 18,
      height: 18,
      fit: BoxFit.cover,
    );
  }
}
