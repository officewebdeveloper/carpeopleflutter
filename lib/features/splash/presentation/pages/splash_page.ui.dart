import 'package:flutter/material.dart';

import '../../../../core/colors/app_colors.dart';
import '../widgets/company_info_widget.dart';
import '../widgets/swappy_logo_widget.dart';
import '../widgets/swappy_motto_widget.dart';

class SplashPageView extends StatelessWidget {
  const SplashPageView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.accentColor,
      body: Container(
        width: double.infinity,
        color: const Color(0xff3CCAED),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Column(
              children: <Widget>[
                SizedBox(height: 150),
                SwappyLogo(),
                SwappyMotto(),
              ],
            ),
            CompanyInfo()
          ],
        ),
      ),
    );
  }
}
