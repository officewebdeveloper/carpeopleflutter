import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../core/enums/payment_result.dart';
import '../../../../core/enums/payment_type.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../profile/presentation/bloc/get_user_info_bloc.dart';
import '../bloc/payment_bloc.dart';
import '../bloc/payment_operation_bloc.dart';
import '../widgets/payment_bottom_sheet.dart';
import '../widgets/payment_result_bottom_sheet.dart';
import 'payment_page.ui.dart';

class PaymentPage extends StatefulWidget {
  static const String routeName = '/payment';

  const PaymentPage({Key? key}) : super(key: key);

  @override
  State<PaymentPage> createState() => PaymentPageController();
}

class PaymentPageController extends State<PaymentPage> {
  late GetUserInfoBloc _userInfoBloc;
  late GetStorageController controller;
  Map<String, dynamic>? data;
  AppLocalizations? locale;

  @override
  void initState() {
    super.initState();
    _initComponent();
  }

  void _initComponent() {
    controller = Get.put(GetStorageController());
    Future.delayed(Duration.zero, () {
      _userInfoBloc = BlocProvider.of<GetUserInfoBloc>(context, listen: false);
      _userInfoBloc.add(GetUserInfoByIdEvent(controller.getUserId));
    });
  }

  num? swapCost = 0;
  num? insuranceAndService = 0;

  String? swapId;
  String? extendId;
  PaymentType? kind;

  @override
  Widget build(BuildContext context) {
    data = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
    locale = AppLocalizations.of(context)!;

    _initData(data!, context);

    return PaymentPageView(this);
  }

  void _initData(Map<String, dynamic> data, BuildContext context) {
    swapId = data['swapId'];
    swapCost = data['swapCost'];
    insuranceAndService = data["insuranceAndService"];
    kind = data['kind'];
    extendId = data['extendId'];
  }

  void onRetry() {
    _userInfoBloc.add(GetUserInfoByIdEvent(controller.getUserId));
  }

  void paymentStateHandler(context, payState) {
    if (payState is PaymentError) {
      if (!payState.isCard) {
        AppUtil.popLoading(context);
        // print("PaymentErro:" + payState.errorMessage);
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
      if (!payState.isCard) {
        AppUtil.popLoading(context);
        // print("PaymentErro:" + payState.errorMessage);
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
      if (!payState.isCard) {
        AppUtil.popLoading(context);
        showMaterialModalBottomSheet(
          backgroundColor: Colors.transparent,
          context: context,
          builder: (context) => const PaymentResultBottomSheet(
            paymentResult: PaymentResult.successful,
          ),
        ).then((value) {
          Navigator.of(context).pop();
        });
      }
    }

    if (payState is PaymentLoaded) {
      if (!payState.isCard) {
        AppUtil.popLoading(context);
        showMaterialModalBottomSheet(
          backgroundColor: Colors.transparent,
          context: context,
          builder: (context) => const PaymentResultBottomSheet(
            paymentResult: PaymentResult.successful,
          ),
        ).then((value) {
          Navigator.of(context).pop();
        });
      }
    }
  }

  void paymentOperationHandler(context, tState) async {
    if (tState is CreatePaymentError) {
      if (!tState.isCard) {
        AppUtil.popLoading(context);
        AppUtil.showFailureToast(context, tState.failure);
      }
    }

    if (tState is CreateExtendPaymentError) {
      if (!tState.isCard) {
        AppUtil.popLoading(context);
        AppUtil.showFailureToast(context, tState.failure);
      }
    }

    if (tState is CreateExtendPaymentLoaded) {
      if (!tState.isCard) {
        context.read<PaymentBloc>().add(
              PostExtendPaymentEvent(
                context,
                controller.getUserId,
                extendId,
                tState.transaction.id,
                false,
              ),
            );
      }
    }

    if (tState is CreatePaymentLoaded) {
      if (!tState.isCard) {
        context.read<PaymentBloc>().add(
              PostPaymentEvent(
                swapId,
                tState.transaction.id,
                controller.getUserId,
                false,
              ),
            );
      }
    }
  }

  void onConfirmTap() {
    showMaterialModalBottomSheet(
      backgroundColor: Colors.transparent,
      context: context,
      builder: (ctx) => PaymentBottomSheet(
        paymentType: kind,
        swapId: swapId,
        extendId: extendId,
      ),
    );
  }
}
