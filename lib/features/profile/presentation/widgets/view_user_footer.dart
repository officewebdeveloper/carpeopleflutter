import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:swappy/core/util/get_storage_controller.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../domain/entities/user.dart';

class ViewUserFooter extends StatelessWidget {
  const ViewUserFooter({
    Key? key,
    required this.user,
    required this.onCallTap,
    required this.onChatTap,
  }) : super(key: key);

  final User? user;
  final VoidCallback onCallTap;
  final VoidCallback onChatTap;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const CustomDivider(),
        Container(
          height: StyleConsts.footerHeight,
          width: double.maxFinite,
          decoration: StyleConsts.footerDecoration,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  if (user!.callAllowed != null && user!.callAllowed!)
                    Expanded(
                      child: CustomButton(
                        onTap: onCallTap,
                        title: locale.call,
                        width: double.infinity,
                        height: StyleConsts.buttonHeight,
                        margin: const EdgeInsetsDirectional.only(
                          start: StyleConsts.margin,
                          end: 6,
                        ),
                        color: const Color(0xff42d39f),
                      ),
                    ),
                  if (user!.id != controller.getUserId)
                    Expanded(
                      child: CustomButton(
                        onTap: onChatTap,
                        title: locale.chat,
                        width: double.infinity,
                        height: StyleConsts.buttonHeight,
                        margin: EdgeInsetsDirectional.only(
                          start: user!.callAllowed != null && user!.callAllowed!
                              ? 6
                              : StyleConsts.margin,
                          end: StyleConsts.margin,
                        ),
                        color: const Color(0xff5FC0D8),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
