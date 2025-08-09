// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/enums/payment_result.dart';
import '../../../../core/enums/payment_type.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_field_decoration.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/widgets/bottom_sheet_handle.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../bloc/payment_bloc.dart';
import '../bloc/payment_operation_bloc.dart';
import 'payment_result_bottom_sheet.dart';

class PaymentBottomSheet extends StatefulWidget {
  final PaymentType? paymentType;
  final String? swapId;
  final String? extendId;
  const PaymentBottomSheet({
    Key? key,
    required this.paymentType,
    required this.swapId,
    required this.extendId,
  }) : super(key: key);

  @override
  State<PaymentBottomSheet> createState() => _PaymentBottomSheetState();
}

class _PaymentBottomSheetState extends State<PaymentBottomSheet> {
  CardFieldInputDetails? _card;
  late GetStorageController _controller;
  late ISentrySpan transaction;

  @override
  void initState() {
    super.initState();
    _controller = Get.put(GetStorageController());
    transaction = Sentry.startTransaction(
      'swapPayment()',
      widget.paymentType!.title,
    );
  }

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;

    return WillPopScope(
      onWillPop: AppUtil.onBottomSheetBackPressed,
      child: AnimatedPadding(
        duration: const Duration(milliseconds: AppConsts.animationDefault),
        padding:
            EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: SingleChildScrollView(
          controller: ModalScrollController.of(context),
          child: Container(
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(StyleConsts.bottomSheetRadius),
                topRight: Radius.circular(StyleConsts.bottomSheetRadius),
              ),
              color: Colors.white,
            ),
            child: BlocListener<PaymentOperationBloc, PaymentOperationState>(
              listener: _paymentOperationHandler,
              child: BlocListener<PaymentBloc, PaymentState>(
                listener: _paymentStateHandler,
                child: SafeArea(
                  top: false,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const BottomSheetHandle(),
                      const SizedBox(height: StyleConsts.padding),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          _Header(locale: locale),
                          _CardNumberInputField(onCardChanged: onCardChanged),
                          const CustomDivider(
                            verticalMargin: VerticalMargin.symmetric(
                              margin: StyleConsts.padding,
                            ),
                          ),
                          CustomButton(
                            onTap: onPayTap,
                            title: locale.pay,
                            width: double.maxFinite,
                            margin: const EdgeInsetsDirectional.only(
                              start: StyleConsts.padding,
                              end: StyleConsts.padding,
                              bottom: StyleConsts.padding,
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _paymentStateHandler(BuildContext context, PaymentState payState) {
    if (payState is PaymentError) {
      if (payState.isCard) {
        transaction.status = SpanStatus.fromString(
          AppUtil.mapFailureToMessage(context, payState.failure),
        );
        transaction.finish();
        AppUtil.popLoading(context);
        //// print("PaymentErro:" + payState.errorMessage);
        showMaterialModalBottomSheet(
          backgroundColor: Colors.transparent,
          context: context,
          builder: (context) => const PaymentResultBottomSheet(
            paymentResult: PaymentResult.unsuccessful,
          ),
        );
      }
    }

    if (payState is ExtendPaymentError) {
      if (payState.isCard) {
        transaction.status = SpanStatus.fromString(
          AppUtil.mapFailureToMessage(context, payState.failure),
        );
        transaction.finish();
        AppUtil.popLoading(context);
        //// print("PaymentErro:" + payState.errorMessage);
        showMaterialModalBottomSheet(
          backgroundColor: Colors.transparent,
          context: context,
          builder: (context) => const PaymentResultBottomSheet(
            paymentResult: PaymentResult.unsuccessful,
          ),
        );
      }
    }

    if (payState is ExtendPaymentLoaded) {
      if (payState.isCard) {
        transaction.status = const SpanStatus.ok();
        transaction.finish();
        AppUtil.popLoading(context);
        showMaterialModalBottomSheet(
          backgroundColor: Colors.transparent,
          context: context,
          builder: (context) => const PaymentResultBottomSheet(
            paymentResult: PaymentResult.successful,
          ),
        ).then((value) {
          Navigator.of(context).pop();
          Navigator.of(context).pop();
        });
      }
    }

    if (payState is PaymentLoaded) {
      if (payState.isCard) {
        transaction.status = const SpanStatus.ok();
        transaction.finish();
        AppUtil.popLoading(context);
        showMaterialModalBottomSheet(
          backgroundColor: Colors.transparent,
          context: context,
          builder: (context) => const PaymentResultBottomSheet(
            paymentResult: PaymentResult.successful,
          ),
        ).then((value) {
          Navigator.of(context).pop();
          Navigator.of(context).pop();
        });
      }
    }
  }

  void _paymentOperationHandler(
    BuildContext context,
    PaymentOperationState tState,
  ) async {
    if (tState is CreatePaymentError) {
      if (tState.isCard) {
        final errorMsg = AppUtil.mapFailureToMessage(context, tState.failure);
        transaction.status = SpanStatus.fromString(errorMsg);
        AppUtil.popLoading(context);
        // print(
        // "PayError: ${AppUtil.mapFailureToMessage(context, tState.failure)}");
        AppUtil.showToast(errorMsg);
      }
    }

    if (tState is CreateExtendPaymentError) {
      if (tState.isCard) {
        final errorMsg = AppUtil.mapFailureToMessage(context, tState.failure);
        transaction.status = SpanStatus.fromString(errorMsg);
        AppUtil.popLoading(context);
        // print(
        // "ExtendPayError: ${AppUtil.mapFailureToMessage(context, tState.failure)}");
        AppUtil.showToast(errorMsg);
      }
    }

    if (tState is CreateExtendPaymentLoaded) {
      if (tState.isCard) {
        final extendPaymentCreated = transaction.startChild(
          'startPaymentExtend',
          description: 'Send payment data to stripe',
        );
        // print("GOING OK");
        // print(
        //   tState.transaction.id,
        // );

        try {
          //// print("Paying is card");
          final clientSecret = tState.transaction.stripeClientSecret!;

          final billingDetails = BillingDetails(
            email: _controller.getEmail,
            name: _controller.getFullName,
            phone: _controller.getPhoneNumber,
          );

          PaymentMethodData paymentMethodData = PaymentMethodData(
            billingDetails: billingDetails,
          );

          // ignore: unused_local_variable
          final paymentIntent = await Stripe.instance.confirmPayment(
            paymentIntentClientSecret: clientSecret,
            data: PaymentMethodParams.card(
              paymentMethodData: paymentMethodData,
            ),
          );

          if (paymentIntent.status == PaymentIntentsStatus.Succeeded) {
            extendPaymentCreated.status = const SpanStatus.ok();
            extendPaymentCreated.finish();
            //// print("Paying succeded");
            context.read<PaymentBloc>().add(
                  PostExtendPaymentEvent(
                    context,
                    _controller.getUserId,
                    widget.extendId,
                    tState.transaction.id ?? "",
                    true,
                  ),
                );
          } else {
            extendPaymentCreated.status = const SpanStatus.unauthenticated();
            extendPaymentCreated.finish();
            transaction.finish();
            AppUtil.popLoading(context);
            showMaterialModalBottomSheet(
              backgroundColor: Colors.transparent,
              context: context,
              builder: (context) => const PaymentResultBottomSheet(
                paymentResult: PaymentResult.unsuccessful,
              ),
            );
          }
        } catch (e) {
          extendPaymentCreated.throwable = e;
          extendPaymentCreated.status = const SpanStatus.internalError();
          extendPaymentCreated.finish();
          transaction.finish();
          AppUtil.popLoading(context);
          showMaterialModalBottomSheet(
            backgroundColor: Colors.transparent,
            context: context,
            builder: (context) => const PaymentResultBottomSheet(
              paymentResult: PaymentResult.unsuccessful,
            ),
          );
        }
      }
    }

    if (tState is CreatePaymentLoaded) {
      if (tState.isCard) {
        final swapPaymentCreated = transaction.startChild(
          'startSwapPayment',
          description: 'Send swap payment data to stripe',
        );
        try {
          // print("Paying is card");
          final clientSecret = tState.transaction.stripeClientSecret!;

          final billingDetails = BillingDetails(
            email: _controller.getEmail,
            name: _controller.getFullName,
            phone: _controller.getPhoneNumber,
          );

          PaymentMethodData paymentMethodData =
              PaymentMethodData(billingDetails: billingDetails);

          // ignore: unused_local_variable
          final paymentIntent = await Stripe.instance.confirmPayment(
            paymentIntentClientSecret: clientSecret,
            data: PaymentMethodParams.card(
              paymentMethodData: paymentMethodData,
            ),
          );

          if (paymentIntent.status == PaymentIntentsStatus.Succeeded) {
            // print("Paying succeded");
            swapPaymentCreated.status = const SpanStatus.ok();
            swapPaymentCreated.finish();
            context.read<PaymentBloc>().add(
                  PostPaymentEvent(
                    widget.swapId,
                    tState.transaction.id ?? "",
                    _controller.getUserId,
                    true,
                  ),
                );
          } else {
            swapPaymentCreated.status = const SpanStatus.unauthenticated();
            swapPaymentCreated.finish();
            transaction.finish();
            AppUtil.popLoading(context);
            showMaterialModalBottomSheet(
              backgroundColor: Colors.transparent,
              context: context,
              builder: (context) => const PaymentResultBottomSheet(
                paymentResult: PaymentResult.unsuccessful,
              ),
            );
          }
        } catch (e) {
          swapPaymentCreated.throwable = e;
          swapPaymentCreated.status = const SpanStatus.internalError();
          swapPaymentCreated.finish();
          transaction.finish();
          AppUtil.popLoading(context);
          // print("ERRORRRR:" + e.toString());
          showMaterialModalBottomSheet(
            backgroundColor: Colors.transparent,
            context: context,
            builder: (context) => const PaymentResultBottomSheet(
              paymentResult: PaymentResult.unsuccessful,
            ),
          );
        }
      }
    }
  }

  void onCardChanged(card) {
    setState(() {
      _card = card;
    });
  }

  void onPayTap() {
    try {
      if (_card != null && _card!.complete) {
        AppUtil.showLoading(context);
        if (widget.paymentType == PaymentType.swap) {
          context.read<PaymentOperationBloc>().add(PostCreatePaymentEvent(
                _controller.getUserId,
                widget.swapId,
                true,
              ));
        } else if (widget.paymentType == PaymentType.extendTime) {
          context.read<PaymentOperationBloc>().add(
                PostCreateExtendPaymentEvent(
                  _controller.getUserId,
                  widget.extendId,
                  true,
                ),
              );
        }
      } else {
        AppUtil.showToast(
          AppLocalizations.of(context)!.pleaseEnterYourCardInfo,
        );
      }
    } catch (e) {
      transaction.throwable = e;
    }
  }
}

class _CardNumberInputField extends StatelessWidget {
  const _CardNumberInputField({
    Key? key,
    required this.onCardChanged,
  }) : super(key: key);

  final Function(CardFieldInputDetails? card) onCardChanged;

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
            Container(
              margin: const EdgeInsetsDirectional.only(
                start: StyleConsts.margin,
                bottom: StyleConsts.margin,
              ),
              child: Text(
                AppLocalizations.of(context)!.paymentInfo,
                style: TextStyles.textMediumBold,
              ),
            ),
            CardField(
              onCardChanged: onCardChanged,
              cvcHintText: AppConsts.cvcHintText,
              expirationHintText: AppConsts.expirationHintText,
              numberHintText: AppConsts.creditCardHintText,
              style: TextStyles.textMedium,
              cursorColor: AppColors.accentColor,
              decoration: TextFieldDecoration.inputDecoration(
                context,
                "",
              ),
            ),
          ],
        ));
  }
}

class _Header extends StatelessWidget {
  const _Header({
    Key? key,
    required this.locale,
  }) : super(key: key);

  final AppLocalizations locale;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Row(
          children: <Widget>[
            const SizedBox(width: StyleConsts.mediumMargin),
            Container(
              margin: const EdgeInsetsDirectional.only(
                bottom: StyleConsts.textMargin,
              ),
              child: Text(
                locale.pay,
                style: TextStyles.textTitleMediumBold,
              ),
            ),
          ],
        ),
        Row(
          children: <Widget>[
            const SizedBox(width: StyleConsts.mediumMargin),
            Text(
              locale.enterYourPaymentInfoToContinue,
              style: TextStyles.textMedium.copyWith(
                color: AppColors.textSubtitleColor,
              ),
            ),
          ],
        ),
        const CustomDivider(
          verticalMargin: VerticalMargin.symmetric(margin: StyleConsts.padding),
        )
      ],
    );
  }
}
