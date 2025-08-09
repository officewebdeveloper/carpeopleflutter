import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/credit_card_formatter.dart';
import '../../../../core/util/currency_format.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/util/time_util.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_card.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_refreshable_list.dart';
import '../../../profile/domain/entities/user.dart';
import '../../../profile/presentation/bloc/get_user_info_bloc.dart';
import '../../domain/entities/withdraw.dart';
import '../bloc/card_operation_bloc.dart';
import '../bloc/cards_bloc.dart';
import '../bloc/withdraw_operation_bloc.dart';
import '../bloc/withdraws_bloc.dart';
import 'new_card_bottom_sheet.dart';
import 'select_card_bottom_sheet.dart';
import 'send_withdraw_request_widget.dart';

class WithdrawRequestWidget extends StatefulWidget {
  final List<Withdraw> withdraws;
  final User user;

  const WithdrawRequestWidget({
    Key? key,
    required this.withdraws,
    required this.user,
  }) : super(key: key);

  @override
  State<WithdrawRequestWidget> createState() => _WithdrawRequestWidgetState();
}

class _WithdrawRequestWidgetState extends State<WithdrawRequestWidget>
    with AutomaticKeepAliveClientMixin {
  TextEditingController? _amountController;
  String cardId = "";
  AppLocalizations? _locale;
  final formKey = GlobalKey<FormBuilderState>();

  @override
  void initState() {
    super.initState();
    _amountController = TextEditingController();
  }

  @override
  void dispose() {
    _amountController!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    _locale = AppLocalizations.of(context);

    return KeyboardDismisser(
      child: CustomRefreshableList(
        onRefresh: onRefresh,
        padding: const EdgeInsetsDirectional.only(
          top: StyleConsts.margin,
          bottom: StyleConsts.padding,
        ),
        children: [
          Column(
            children: <Widget>[
              _WalletBalanceCard(
                widget: widget,
                locale: _locale,
              ),
              Container(
                margin: const EdgeInsets.symmetric(
                  horizontal: StyleConsts.margin,
                ),
                child: CustomCard(
                  topMargin: StyleConsts.margin,
                  width: double.infinity,
                  topPadding: StyleConsts.mediumMargin,
                  bottomPadding: StyleConsts.mediumMargin,
                  decoration: StyleConsts.universalDecoration,
                  children: [
                    _WithdrawHeader(locale: _locale, state: _isWithdrawSent()),
                    const _Divider(),
                    if (_isWithdrawSent()) _WithdrawSent(widget: widget),
                    if (_newWithdraw())
                      SendWithDrawRequestWidget(
                        amountController: _amountController,
                        //onAmountChanged: onAmountChanged,
                        getUserCards: getUserCards,
                        cardOperationHandler: _cardOperationHandler,
                        cardStateHandler: _cardStateHandler,
                        cardIdUpdated: cardIdUpdated,
                        formKey: formKey,
                      ),
                    const _Divider(),
                    _WithdrawActionButton(
                      isWithdrawSent: _isWithdrawSent(),
                      withdrawOperationHandler: withdrawOperationHandler,
                      onActionButtonTap: onActionButtonTap,
                    )
                  ],
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Future<void> onRefresh() async {
    context
        .read<GetUserInfoBloc>()
        .add(GetUserInfoByIdEvent(controller.getUserId));
    context.read<WithdrawsBloc>().add(GetWithdrawsEvent(
          controller.getUserId,
        ));
  }

  bool _isWithdrawSent() {
    return (widget.withdraws.isNotEmpty &&
        (widget.withdraws.last.withdrawStatus == WithdrawStatus.newWithdraw ||
            widget.withdraws.last.withdrawStatus == WithdrawStatus.active));
  }

  bool _newWithdraw() {
    return widget.withdraws.isEmpty ||
        (widget.withdraws.isNotEmpty &&
            (widget.withdraws.last.withdrawStatus == WithdrawStatus.done ||
                widget.withdraws.last.withdrawStatus ==
                    WithdrawStatus.cancelled));
  }

  void getUserCards() {
    AppUtil.showLoading(context);
    context.read<CardsBloc>().add(
          GetCardsEvent(
            controller.getUserId,
          ),
        );
  }

  void _cardStateHandler(context, state) {
    if (state is CardsError) {
      AppUtil.popLoading(context);
      AppUtil.showFailureToast(context, state.failure);
    }

    if (state is CardsLoaded) {
      AppUtil.popLoading(context);
      if (state.cards.isNotEmpty) {
        showMaterialModalBottomSheet(
          context: context,
          backgroundColor: Colors.transparent,
          builder: (context) => SelectCardBottomSheet(cards: state.cards),
        ).then((value) {});
      } else {
        showMaterialModalBottomSheet(
          context: context,
          backgroundColor: Colors.transparent,
          builder: (context) => NewCardBottomSheet(),
        );
      }
    }
  }

  void _cardOperationHandler(context, cOpState) {
    if (cOpState is CardOperationError) {
      AppUtil.popLoading(context);
      AppUtil.showToast(AppUtil.mapFailureToMessage(context, cOpState.failure));
    }

    if (cOpState is CardOperationLoaded) {
      BlocProvider.of<CardsBloc>(context).add(
        GetCardsEvent(
          controller.getUserId,
        ),
      );
    }
  }

  cardIdUpdated(String? id) {
    cardId = id ?? "";
  }

  void withdrawOperationHandler(
    BuildContext context,
    WithdrawOperationState withdrawOP,
  ) {
    if (withdrawOP is CreateWithdrawError) {
      AppUtil.popLoading(context);
      AppUtil.showToast(
          AppUtil.mapFailureToMessage(context, withdrawOP.failure));
    }

    if (withdrawOP is DeleteWithdrawError) {
      AppUtil.popLoading(context);
      AppUtil.showToast(
          AppUtil.mapFailureToMessage(context, withdrawOP.failure));
    }

    if (withdrawOP is CreateWithdrawLoaded) {
      AppUtil.popLoading(context);
      context
          .read<GetUserInfoBloc>()
          .add(GetUserInfoByIdEvent(controller.getUserId));
      context.read<WithdrawsBloc>().add(GetWithdrawsEvent(
            controller.getUserId,
          ));
    }

    if (withdrawOP is DeleteWithdrawLoaded) {
      AppUtil.popLoading(context);
      context
          .read<GetUserInfoBloc>()
          .add(GetUserInfoByIdEvent(controller.getUserId));
      context.read<WithdrawsBloc>().add(GetWithdrawsEvent(
            controller.getUserId,
          ));
    }
  }

  void onActionButtonTap(bool isWithdrawSent) {
    if (isWithdrawSent) {
      // debugPrint("Deleting");
      AppUtil.showLoading(context);
      context.read<WithdrawOperationBloc>().add(DeleteWithdrawEvent(
            widget.withdraws.last.id,
          ));
    } else {
      if (cardId.isNotEmpty) {
        formKey.currentState!.save();
        if (formKey.currentState!.validate()) {
          // debugPrint("ISVALID");
          AppUtil.showLoading(context);
          context.read<WithdrawOperationBloc>().add(PostAddWithdrawEvent(
                controller.getUserId,
                cardId,
                int.parse(_amountController!.text.replaceAll(',', '').trim()),
              ));
        }
      } else {
        AppUtil.showToast(
          _locale!.pleaseSelectACreditCard,
        );
      }
    }
  }

  @override
  bool get wantKeepAlive => true;
}

class _WithdrawActionButton extends StatelessWidget {
  const _WithdrawActionButton({
    Key? key,
    required this.isWithdrawSent,
    required this.withdrawOperationHandler,
    required this.onActionButtonTap,
  }) : super(key: key);

  final bool isWithdrawSent;
  final Function(BuildContext context, WithdrawOperationState state)
      withdrawOperationHandler;
  final Function(bool isWithdrawSent) onActionButtonTap;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return BlocListener<WithdrawOperationBloc, WithdrawOperationState>(
      listener: withdrawOperationHandler,
      child: CustomButton(
        onTap: () => onActionButtonTap(isWithdrawSent),
        title: isWithdrawSent ? locale!.cancelRequest : locale!.withdraw,
        width: double.infinity,
        margin: const EdgeInsetsDirectional.only(
          start: StyleConsts.mediumMargin,
          end: StyleConsts.mediumMargin,
        ),
        color: isWithdrawSent ? AppColors.lightButtonBG : null,
        textColor: isWithdrawSent ? AppColors.textSubtitleColor : null,
      ),
    );
  }
}

class _WithdrawSent extends StatelessWidget {
  const _WithdrawSent({
    Key? key,
    required this.widget,
  }) : super(key: key);

  final WithdrawRequestWidget widget;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Container(
      margin: const EdgeInsetsDirectional.only(
        start: StyleConsts.mediumMargin,
        end: StyleConsts.mediumMargin,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            locale.creditCardNumber,
            style: TextStyles.textMediumBold,
          ),
          const SizedBox(height: 4),
          Text(
            starCreditCard(widget.withdraws.last.creditCard!.cardNumber!),
            style: TextStyles.textSmall.copyWith(
              color: AppColors.textSubtitleColor,
            ),
          ),
          const _Divider(),
          Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      locale.amount,
                      style: TextStyles.textMediumBold,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "${locale.currency} ${addSpaces(widget.withdraws.last.amount)}",
                      style: TextStyles.textSmall
                          .copyWith(color: AppColors.accentColor),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      locale.date,
                      style: TextStyles.textMediumBold,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      TimeUtil.getWithdrawTime(widget.withdraws.last.created!),
                      style: TextStyles.textSmall.copyWith(
                        color: AppColors.textSubtitleColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}

class _WithdrawHeader extends StatelessWidget {
  const _WithdrawHeader({
    Key? key,
    required this.locale,
    required this.state,
  }) : super(key: key);

  final AppLocalizations? locale;
  final bool state;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(
        start: StyleConsts.mediumMargin,
        end: StyleConsts.mediumMargin,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            locale!.withdrawDetail,
            style: TextStyles.textTitleMediumBold,
          ),
          const SizedBox(height: 4),
          Text(
            state
                ? locale!.withdrawRequestHasBeenSent
                : locale!.moneyWillBeDeposited,
            style: TextStyles.textMedium.copyWith(
              color: AppColors.textSubtitleColor,
            ),
          )
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const CustomDivider(
      verticalMargin: VerticalMargin.symmetric(margin: StyleConsts.padding),
    );
  }
}

class _WalletBalanceCard extends StatelessWidget {
  const _WalletBalanceCard({
    Key? key,
    required this.widget,
    required this.locale,
  }) : super(key: key);

  final WithdrawRequestWidget widget;
  final AppLocalizations? locale;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      child: CustomCard(
        topMargin: 0,
        width: double.infinity,
        topPadding: StyleConsts.mediumMargin,
        bottomPadding: StyleConsts.mediumMargin,
        bottomMargin: 0,
        decoration: StyleConsts.universalDecoration,
        children: [
          Row(
            children: [
              const SizedBox(width: StyleConsts.mediumMargin),
              Text(
                locale!.wallet,
                style: TextStyles.textMediumBold,
              ),
              const SizedBox(width: StyleConsts.mediumMargin)
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const SizedBox(width: StyleConsts.mediumMargin),
              Text(
                '${locale!.currency} ${addSpaces(widget.user.accountBalance)}',
                style:
                    TextStyles.textSmall.copyWith(color: AppColors.accentColor),
              ),
              const SizedBox(width: StyleConsts.mediumMargin),
            ],
          )
        ],
      ),
    );
  }
}
