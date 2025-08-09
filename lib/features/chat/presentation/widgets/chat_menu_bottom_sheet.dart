import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../swap/presentation/widgets/swap_custom_divider.dart';

class ChatMenutBottomSheet extends StatelessWidget {
  const ChatMenutBottomSheet({
    Key? key,
    required VoidCallback onReportTap,
    required VoidCallback onBlockTap,
    required VoidCallback onDeleteChatTap,
  })  : _onReportTap = onReportTap,
        _onBlockTap = onBlockTap,
        _onDeleteChatTap = onDeleteChatTap,
        super(key: key);

  final VoidCallback _onReportTap;
  final VoidCallback _onBlockTap;
  final VoidCallback _onDeleteChatTap;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            decoration: StyleConsts.bottomSheetBoxDecoration,
            margin: const EdgeInsets.symmetric(
              horizontal: 12,
            ),
            child: Column(
              children: [
                _MenuButton(
                  onTap: _onReportTap,
                  title: locale!.report,
                  style: TextStyles.textMedium,
                ),
                const SwapCustomDivider(
                  margin: EdgeInsetsDirectional.zero,
                ),
                _MenuButton(
                  onTap: _onBlockTap,
                  title: locale.block,
                  style:
                      TextStyles.textMedium.copyWith(color: AppColors.colorRed),
                ),
                const SwapCustomDivider(
                  margin: EdgeInsetsDirectional.zero,
                ),
                _MenuButton(
                  onTap: _onDeleteChatTap,
                  title: locale.deleteChat,
                  style:
                      TextStyles.textMedium.copyWith(color: AppColors.colorRed),
                ),
              ],
            ),
          ),
          const _CancelButton(),
        ],
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  const _MenuButton({
    Key? key,
    required VoidCallback onTap,
    required String title,
    required TextStyle style,
  })  : _onTap = onTap,
        _title = title,
        _style = style,
        super(key: key);

  final VoidCallback _onTap;
  final String _title;
  final TextStyle _style;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _onTap,
      child: SizedBox(
        height: 48,
        child: Center(
          child: Text(
            _title,
            style: _style,
          ),
        ),
      ),
    );
  }
}

class _CancelButton extends StatelessWidget {
  const _CancelButton({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        Navigator.pop(context);
      },
      child: Container(
        height: StyleConsts.buttonHeight,
        margin: const EdgeInsets.symmetric(
          horizontal: StyleConsts.padding,
          vertical: StyleConsts.padding,
        ),
        decoration: StyleConsts.bottomSheetBoxDecoration,
        child: Center(
          child: Text(
            AppLocalizations.of(context)!.cancel,
            style: TextStyles.textMedium.copyWith(
              color: AppColors.textSubtitleColor,
            ),
          ),
        ),
      ),
    );
  }
}
