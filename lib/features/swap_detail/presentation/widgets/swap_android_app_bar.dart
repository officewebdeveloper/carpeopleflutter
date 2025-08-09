import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/enums/swap_status.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_icon.dart';
import '../../../swap/domain/entities/swap_request.dart';
import 'swap_app_bar_title.dart';
import 'swap_menu_bottom_sheet.dart';

class SwapAndroidAppBar extends StatelessWidget implements PreferredSizeWidget {
  const SwapAndroidAppBar({
    Key? key,
    required AppLocalizations? locale,
    required SwapRequest? request,
    required bool isMe,
    required this.parentContext,
  })  : _locale = locale,
        _request = request,
        _isMe = isMe,
        super(key: key);

  final AppLocalizations? _locale;
  final SwapRequest? _request;
  final bool _isMe;
  final BuildContext parentContext;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: kToolbarHeight,
      child: AppBar(
        leading: CustomBackButton(parentContext),
        title: SwapAppBarTitle(locale: _locale),
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: CustomDivider(),
        ),
        actions: [
          if (_request!.swapStatus != SwapStatus.swapping)
            const IconButton(
              icon: CustomIcon(
                icon: AppIcons.menuDot,
                color: Colors.transparent,
                size: StyleConsts.iconSize,
              ),
              onPressed: null,
            )
          else
            IconButton(
              icon: const CustomIcon(
                icon: AppIcons.menuDot,
                size: StyleConsts.iconSize,
              ),
              onPressed: () {
                try {
                  showMaterialModalBottomSheet(
                    backgroundColor: Colors.transparent,
                    context: context,
                    builder: (context) => SwapMenuBottomSheet(
                      swapRequest: _request,
                      isMe: _isMe,
                    ),
                  );
                } catch (e, s) {
                  AppUtil.captureException(e, stackTrace: s);
                }
              },
            )
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
