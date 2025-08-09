import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../app_constants/app_images.dart';
import '../error/failures.dart';
import '../util/app_util.dart';
import 'custom_error_widget.dart';

class HttpErrorWidget extends StatelessWidget {
  final Failure? failure;
  final VoidCallback? onRetry;
  const HttpErrorWidget({
    Key? key,
    required this.failure,
    required this.onRetry,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    final message = AppUtil.mapFailureToMessage(context, failure);
    return message == locale.noInternetConnectionError
        ? CustomErrorWidget(
            svgImage: AppImages.vectorConnectionTimedOut,
            svgWidth: 180,
            svgHeight: 180,
            title: locale.noInternetConnection,
            message: locale.noInternetConnectionDetail,
            firstButtonTitle: locale.tryAgain,
            firstOnTap: onRetry,
          )
        : CustomErrorWidget(
            svgImage: AppImages.vectorConnectionTimedOut,
            svgWidth: 180,
            svgHeight: 180,
            title: locale.serverFailure,
            message: locale.serverFailureDetail,
            firstButtonTitle: locale.tryAgain,
            firstOnTap: onRetry,
          );
  }
}
