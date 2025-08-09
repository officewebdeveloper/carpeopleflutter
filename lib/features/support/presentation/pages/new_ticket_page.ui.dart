import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_footer.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../../../../core/widgets/widget_view.dart';
import '../bloc/send_ticket_bloc.dart';
import '../widgets/support_message_input_field.dart';
import '../widgets/support_title_input_field.dart';
import 'new_ticket_page.dart';

class NewTicketPageView
    extends WidgetView<NewTicketPage, NewTicketPageController> {
  const NewTicketPageView(
    NewTicketPageController state, {
    Key? key,
  }) : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: AndroidAppBar(
        title: state.locale!.ticket,
        leading: CustomBackButton(context),
      ),
      cupertinoNavBar: IOSNavigationBar(
        title: state.locale!.ticket,
        leading: CustomBackButton(context),
      ),
      body: KeyboardDismisser(
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: Column(
                        children: [
                          Container(
                            width: double.infinity,
                            margin: const EdgeInsetsDirectional.only(
                              top: StyleConsts.margin,
                              start: StyleConsts.margin,
                              end: StyleConsts.margin,
                            ),
                            decoration: StyleConsts.universalDecoration,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Row(
                                  children: <Widget>[
                                    const SizedBox(
                                        width: StyleConsts.mediumMargin),
                                    Container(
                                      margin: const EdgeInsetsDirectional.only(
                                        top: StyleConsts.mediumMargin,
                                        end: StyleConsts.margin,
                                      ),
                                      child: Text(
                                        state.locale!.createNewTicket,
                                        style: TextStyles.textTitleMediumBold,
                                      ),
                                    ),
                                  ],
                                ),
                                const CustomDivider(
                                  verticalMargin: VerticalMargin.symmetric(
                                    margin: StyleConsts.mediumMargin,
                                  ),
                                ),
                                FormBuilder(
                                  key: state.formKey,
                                  child: Column(
                                    children: [
                                      SupportTitleInputField(
                                        locale: state.locale,
                                        titleController: state.titleController,
                                      ),
                                      const SizedBox(
                                        height: StyleConsts.mediumMargin,
                                      ),
                                      SupportMessageInputField(
                                        locale: state.locale,
                                        messageController:
                                            state.messageController,
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                          const SizedBox(height: StyleConsts.mediumMargin),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              BlocListener<SendTicketBloc, SendTicketState>(
                listener: state.sendTicketStateHandler,
                child: CustomFooter(
                  onTap: state.onSendTap,
                  title: state.locale!.send,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
