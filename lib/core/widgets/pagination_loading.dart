import 'package:flutter/material.dart';

import '../colors/app_colors.dart';
import '../styles/style_consts.dart';

class PaginationLoading extends StatelessWidget {
  const PaginationLoading({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: StyleConsts.margin),
      child: const Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(AppColors.accentColor),
        ),
      ),
    );
  }
}
