import 'package:flutter/material.dart';

import '../colors/app_colors.dart';

class CustomLoadingWidget extends StatelessWidget {
  const CustomLoadingWidget({
    Key? key,
    this.pop = false,
  }) : super(key: key);

  final bool pop;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => pop,
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            CircularProgressIndicator(
                valueColor:
                    AlwaysStoppedAnimation<Color>(AppColors.accentColor)),
          ],
        ),
      ),
    );
  }
}
