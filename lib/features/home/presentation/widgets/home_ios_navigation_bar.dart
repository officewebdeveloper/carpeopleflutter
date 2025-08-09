import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_icon.dart';
import '../../../chat/presentation/pages/chats_page.dart';
import '../cubit/home_search_toggle_cubit.dart';
import 'message_counter.dart';
import 'search_field.dart';

class HomeIOSNavigationBar extends StatelessWidget
    implements ObstructingPreferredSizeWidget {
  const HomeIOSNavigationBar({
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
    return CupertinoNavigationBar(
      automaticallyImplyLeading: false,
      backgroundColor: Colors.white,
      border: const Border(bottom: BorderSide(color: Colors.transparent)),
      padding: const EdgeInsetsDirectional.only(end: 8),
      middle: Center(
        child: BlocBuilder<HomeSearchToggleCubit, bool>(
          builder: (context, state) {
            return _IOSTitle(
              isSearching: state,
              homeSearchController: homeSearchController,
              onSearchEditingComplete: onSearchEditingComplete,
              focusNode: focusNode,
            );
          },
        ),
      ),
      trailing: BlocBuilder<HomeSearchToggleCubit, bool>(
        builder: (context, state) {
          return _IOSTrailing(
            isSearching: state,
            onCancelTap: onCancelTap,
            focusNode: focusNode,
          );
        },
      ),
    );
  }

  @override
  Size get preferredSize =>
      const Size.fromHeight(kMinInteractiveDimensionCupertino);

  @override
  bool shouldFullyObstruct(BuildContext context) {
    final Color backgroundColor =
        CupertinoDynamicColor.maybeResolve(Colors.white, context) ??
            CupertinoTheme.of(context).barBackgroundColor;
    return backgroundColor.alpha == 0xFF;
  }
}

class _IOSTrailing extends StatelessWidget {
  const _IOSTrailing({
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
              margin: const EdgeInsetsDirectional.only(start: 4),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(5),
                  key: UniqueKey(),
                  onTap: onCancelTap,
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
                    child: Text(
                      AppLocalizations.of(context)!.cancel,
                      style: TextStyles.textSmall
                          .copyWith(color: AppColors.accentColor),
                    ),
                  ),
                ),
              ),
            )
          : IconButton(
              padding: const EdgeInsetsDirectional.only(start: 8),
              key: UniqueKey(),
              icon: const CustomIcon(icon: AppIcons.search),
              onPressed: () {
                context.read<HomeSearchToggleCubit>().toggle();
                focusNode.requestFocus();
              },
            ),
    );
  }
}

class HeaderTitle extends StatelessWidget {
  const HeaderTitle({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          AppLocalizations.of(context)!.swappy,
          style: const TextStyle(
            color: AppColors.accentColor,
            fontSize: 20,
            fontFamily: 'FredokaOne',
            fontWeight: FontWeight.w400,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 1),
        Text(
          AppLocalizations.of(context)!.stockholmCity,
          style: TextStyles.textSmall,
        ),
      ],
    );
  }
}

class _IOSTitle extends StatelessWidget {
  const _IOSTitle({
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
                  Padding(
                    padding: const EdgeInsetsDirectional.only(start: 0),
                    child: SizedBox(
                      width: 35,
                      height: 35,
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
                                child: CustomIcon(icon: AppIcons.chats),
                              ),
                            ),
                            const MessageCounter(
                              top: 1,
                              left: 18.5,
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      margin: const EdgeInsetsDirectional.only(
                        start: 22,
                      ),
                      child: const HeaderTitle(),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
