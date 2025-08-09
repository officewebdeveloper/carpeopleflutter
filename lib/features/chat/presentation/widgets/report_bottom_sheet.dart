import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/enums/alert_type.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_alert_sheet.dart';
import '../../../../core/widgets/custom_check_box.dart';
import '../../data/models/chat_data_model.dart';

class ReportBottomSheet extends StatefulWidget {
  const ReportBottomSheet({
    Key? key,
    required this.chatData,
    required this.onReportTap,
  }) : super(key: key);

  final ChatDataModel chatData;
  final Function(bool block, bool report, bool deleteChat) onReportTap;

  @override
  State<ReportBottomSheet> createState() => _ReportBottomSheetState();
}

class _ReportBottomSheetState extends State<ReportBottomSheet> {
  bool _blockUser = true;

  bool _deleteChat = true;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return CustomAlertSheet(
      alertType: AlertType.warning,
      title:
          "${locale!.report} ${widget.chatData.username}${locale.questionMark}",
      description: locale.reportLastMessageToAdmin,
      descriptionStyle: TextStyles.textSmall.copyWith(fontSize: 10),
      btnTap: () => widget.onReportTap(_blockUser, true, _deleteChat),
      btnTitle: locale.report,
      customWidgets: Column(
        children: [
          const SizedBox(height: 16),
          CustomCheckbox(
            isChecked: _blockUser,
            onChange: (isChecked) {
              setState(() {
                _blockUser = isChecked;
              });
            },
            text: locale.blockUser,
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
