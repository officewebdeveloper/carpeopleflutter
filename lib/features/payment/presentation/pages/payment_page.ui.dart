import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/http_error_widget.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../../../../core/widgets/widget_view.dart';
import '../../../profile/presentation/bloc/get_user_info_bloc.dart';
import '../bloc/payment_bloc.dart';
import '../bloc/payment_operation_bloc.dart';
import '../widgets/payment_confirm_button.dart';
import '../widgets/payment_items.dart';
import 'payment_page.dart';

class PaymentPageView extends WidgetView<PaymentPage, PaymentPageController> {
  const PaymentPageView(PaymentPageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: AndroidAppBar(
        title: state.locale!.payment,
        leading: CustomBackButton(context),
      ),
      cupertinoNavBar: IOSNavigationBar(
        title: state.locale!.payment,
        leading: CustomBackButton(context),
      ),
      body: BlocListener<PaymentOperationBloc, PaymentOperationState>(
        listener: state.paymentOperationHandler,
        child: BlocListener<PaymentBloc, PaymentState>(
          listener: state.paymentStateHandler,
          child: SafeArea(
            child: BlocBuilder<GetUserInfoBloc, GetUserInfoState>(
              builder: (context, guiState) {
                if (guiState is GetUserInfoLoading) {
                  return const CustomLoadingWidget(pop: true);
                } else if (guiState is GetUserInfoLoaded) {
                  return Column(
                    children: <Widget>[
                      Expanded(
                        child: PaymentItems(
                          swapCost: state.swapCost,
                          insuranceAndService: state.insuranceAndService,
                          context: context,
                          locale: state.locale!,
                        ),
                      ),
                      PaymentConfirmButton(
                        locale: state.locale!,
                        onConfirmTap: state.onConfirmTap,
                      )
                    ],
                  );
                } else if (guiState is GetUserInfoError) {
                  return HttpErrorWidget(
                    failure: guiState.failure,
                    onRetry: state.onRetry,
                  );
                } else {
                  return const Offstage();
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
