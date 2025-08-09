import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/enums/alert_type.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_alert_sheet.dart';
import '../../../../core/widgets/custom_check_box.dart';
import '../../data/models/chat_data_model.dart';

class BlockBottomSheet extends StatefulWidget {
  const BlockBottomSheet({
    Key? key,
    required this.chatData,
    required this.blockTap,
  }) : super(key: key);

  final ChatDataModel chatData;
  final Function(bool block, bool report, bool deleteChat) blockTap;

  @override
  State<BlockBottomSheet> createState() => _BlockBottomSheetState();
}

class _BlockBottomSheetState extends State<BlockBottomSheet> {
  bool _reportUser = true;

  bool _deleteChat = true;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return CustomAlertSheet(
      alertType: AlertType.warning,
      title:
          "${locale!.block} ${widget.chatData.username}${locale.questionMark}",
      description: locale.blockDetail,
      descriptionStyle: TextStyles.textSmall.copyWith(fontSize: 10),
      btnTap: () => widget.blockTap(true, _reportUser, _deleteChat),
      btnTitle: locale.block,
      customWidgets: Column(
        children: [
          const SizedBox(height: 16),
          CustomCheckbox(
            isChecked: _reportUser,
            onChange: (isChecked) {
              setState(() {
                _reportUser = isChecked;
              });
            },
            text: locale.reportLastMessageToAdmin,
          ),
          const SizedBox(height: 12),
          CustomCheckbox(
            isChecked: _deleteChat,
            onChange: (isChecked) {
              setState(() {
                _deleteChat = isChecked;
              });
            },
            text: locale.deleteChat,
          ),
        ],
      ),
      hasBackButton: true,
    );
  }
}
