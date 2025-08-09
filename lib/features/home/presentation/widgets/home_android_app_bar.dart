import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_icon.dart';
import '../../../chat/presentation/pages/chats_page.dart';
import '../cubit/home_search_toggle_cubit.dart';
import 'home_ios_navigation_bar.dart';
import 'message_counter.dart';
import 'search_field.dart';

class HomeAndroidAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAndroidAppBar({
    Key? key,
    required this.homeSearchController,
    required this.onSearchEditingComplete,
    required this.onCancelTap,
    required this.focusNode,
  }) : super(key: key);

  final TextEditingController? homeSearchController;
  final VoidCallback onSearchEditingComplete;
  final VoidCallback onCancelTap;
  final FocusNode focusNode;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: kToolbarHeight,
      child: AppBar(
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        backgroundColor: Colors.white,
        elevation: 0,
        shadowColor: AppColors.shadowColor,
        title: BlocBuilder<HomeSearchToggleCubit, bool>(
          builder: (context, state) {
            return _AndroidTitle(
              isSearching: state,
              homeSearchController: homeSearchController,
              onSearchEditingComplete: onSearchEditingComplete,
              focusNode: focusNode,
            );
          },
        ),
        actions: [
          BlocBuilder<HomeSearchToggleCubit, bool>(
            builder: (context, state) {
              return _AndroidTrailing(
                isSearching: state,
                onCancelTap: onCancelTap,
                focusNode: focusNode,
              );
            },
          )
        ],
      ),
    );
  }

  @override
  Size get preferredSize => AppBar().preferredSize;
}

class _AndroidTrailing extends StatelessWidget {
  const _AndroidTrailing({
    Key? key,
    required this.isSearching,
    required this.onCancelTap,
    required this.focusNode,
  }) : super(key: key);

  final bool isSearching;
  final VoidCallback onCancelTap;
  final FocusNode focusNode;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 50),
      switchInCurve: Curves.easeIn,
      switchOutCurve: Curves.easeOut,
      child: isSearching
          ? Container(
              margin: const EdgeInsetsDirectional.only(end: 8),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(5),
                  key: UniqueKey(),
                  onTap: onCancelTap,
                  child: Padding(
                    padding: const EdgeInsets.all(6),
                    child: Text(
                      AppLocalizations.of(context)!.cancel,
                      style: TextStyles.textSmall
                          .copyWith(color: AppColors.accentColor),
                    ),
                  ),
                ),
              ),
            )
          : Container(
              margin: const EdgeInsetsDirectional.only(end: 8),
              child: IconButton(
                key: UniqueKey(),
                icon: const CustomIcon(icon: AppIcons.search),
                onPressed: () {
                  context.read<HomeSearchToggleCubit>().toggle();
                  focusNode.requestFocus();
                },
              ),
            ),
    );
  }
}

class _AndroidTitle extends StatelessWidget {
  const _AndroidTitle({
    Key? key,
    required this.isSearching,
    required this.homeSearchController,
    required this.onSearchEditingComplete,
    required this.focusNode,
  }) : super(key: key);

  final bool isSearching;
  final TextEditingController? homeSearchController;
  final VoidCallback onSearchEditingComplete;
  final FocusNode focusNode;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      switchInCurve: Curves.easeIn,
      switchOutCurve: Curves.easeOut,
      duration: const Duration(milliseconds: 150),
      child: isSearching
          ? SearchField(
              homeSearchController: homeSearchController,
              onSearchEditingComplete: onSearchEditingComplete,
              focusNode: focusNode,
            )
          : Container(
              alignment: AlignmentDirectional.centerStart,
              key: UniqueKey(),
              width: double.infinity,
              child: Row(
                children: [
                  Container(
                    width: StyleConsts.buttonHeight,
                    height: StyleConsts.buttonHeight,
                    margin: const EdgeInsetsDirectional.only(start: 8),
                    alignment: AlignmentDirectional.centerStart,
                    child: Material(
                      color: Colors.transparent,
                      child: Stack(
                        children: [
                          InkWell(
                            borderRadius: BorderRadius.circular(60),
                            onTap: () {
                              Navigator.of(context)
                                  .pushNamed(ChatsPage.routeName);
                            },
                            child: const Center(
                              child: Padding(
                                padding: EdgeInsets.all(0),
                                child: CustomIcon(icon: AppIcons.chats),
                              ),
                            ),
                          ),
                          const MessageCounter(
                            top: 8,
                            left: 25,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Expanded(
                    child: HeaderTitle(),
                  ),
                ],
              ),
            ),
    );
  }
}
