import 'package:flutter/material.dart';

import '../../../../core/styles/style_consts.dart';

class SettingsCard extends StatelessWidget {
  const SettingsCard({
    Key? key,
    required this.items,
  }) : super(key: key);

  final List<Widget> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsetsDirectional.only(
        start: StyleConsts.margin,
        end: StyleConsts.margin,
        top: StyleConsts.margin,
      ),
      decoration: StyleConsts.universalDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: items,
      ),
    );
  }
}
