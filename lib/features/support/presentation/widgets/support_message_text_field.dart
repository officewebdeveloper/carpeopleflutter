import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_field_decoration.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../domain/entities/ticket.dart';

class SupportMessageTextField extends StatefulWidget {
  final TextEditingController? messageController;
  final ScrollController? scrollController;
  final Ticket? ticket;
  final FocusNode focusNode;
  final Function(String ticketId, String message) onSendTap;

  const SupportMessageTextField({
    Key? key,
    required this.messageController,
    required this.scrollController,
    required this.ticket,
    required this.focusNode,
    required this.onSendTap,
  }) : super(key: key);

  @override
  State<SupportMessageTextField> createState() =>
      _SupportMessageTextFieldState();
}

class _SupportMessageTextFieldState extends State<SupportMessageTextField> {
  bool _isSendActive = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const CustomDivider(),
        Container(
          constraints: const BoxConstraints(minHeight: 72),
          width: double.maxFinite,
          decoration: StyleConsts.footerDecoration,
          padding: const EdgeInsets.all(StyleConsts.padding),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Container(
                color: Colors.white,
                child: TextField(
                  textInputAction: TextInputAction.newline,
                  maxLines: 5,
                  minLines: 1,
                  keyboardType: TextInputType.multiline,
                  controller: widget.messageController,
                  focusNode: widget.focusNode,
                  onChanged: (value) {
                    if (widget.messageController!.text.isNotEmpty) {
                      setState(() {
                        _isSendActive = true;
                      });
                    } else if (widget.messageController!.text.isEmpty) {
                      setState(() {
                        _isSendActive = false;
                      });
                    }
                  },
                  decoration: TextFieldDecoration.inputDecorationMessage(
                    context,
                    AppLocalizations.of(context)!.writeSomething,
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          if (_isSendActive) {
                            if (widget.messageController!.text.isNotEmpty) {
                              widget.onSendTap(
                                widget.ticket?.id ?? "",
                                widget.messageController!.text.trim(),
                              );
                              setState(() {
                                _isSendActive = false;
                              });
                              FocusManager.instance.primaryFocus?.unfocus();
                              widget.messageController!.clear();
                              widget.scrollController!.animateTo(0,
                                  duration: const Duration(milliseconds: 100),
                                  curve: Curves.linear);
                            } else {
                              setState(() {
                                _isSendActive = false;
                              });
                            }
                          }
                        },
                        child: Container(
                          width: 70,
                          height: 45,
                          alignment: Alignment.center,
                          child: Text(
                            AppLocalizations.of(context)!.send,
                            style: TextStyles.textMediumBold.copyWith(
                              color: _isSendActive
                                  ? AppColors.accentColor
                                  : AppColors.textSubtitleColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}
