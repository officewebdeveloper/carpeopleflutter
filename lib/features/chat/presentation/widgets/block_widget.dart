import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_button.dart';

class BlockWidget extends StatelessWidget {
  const BlockWidget({
    Key? key,
    required VoidCallback onUnblockTap,
  })  : _onUnblockTap = onUnblockTap,
        super(key: key);

  final VoidCallback _onUnblockTap;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return Column(
      children: [
        const SizedBox(height: 24),
        Text(
          locale!.userBlocked,
          style: TextStyles.textMediumBold,
        ),
        const SizedBox(height: 8),
        Text(
          locale.youBlockedThisUser,
          style: TextStyles.textSmall.copyWith(
            color: AppColors.textSubtitleColor,
          ),
        ),
        const SizedBox(height: 16),
        CustomButton(
          title: locale.unblockUser,
          margin: const EdgeInsets.symmetric(horizontal: 24),
          width: double.infinity,
          onTap: _onUnblockTap,
        )
      ],
    );
  }
}
