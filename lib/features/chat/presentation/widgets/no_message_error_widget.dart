import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../../core/app_constants/app_images.dart';
import '../../../../core/widgets/custom_error_widget.dart';

class NoMessageErrorWidget extends StatelessWidget {
  const NoMessageErrorWidget({
    Key? key,
    required this.sayHi,
  }) : super(key: key);

  final VoidCallback sayHi;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const SizedBox(height: 70),
        Center(
          child: CustomErrorWidget(
            svgImage: AppImages.vectorStartChat,
            svgWidth: 250,
            svgHeight: 150,
            title: AppLocalizations.of(context)!.startChat,
            message: AppLocalizations.of(context)!.writeSomethingToStartConv,
            firstButtonTitle: AppLocalizations.of(context)!.sayHi,
            firstOnTap: sayHi,
          ),
        ),
      ],
    );
  }
}
