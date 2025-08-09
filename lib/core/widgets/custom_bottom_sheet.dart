import 'package:flutter/material.dart';

import '../styles/style_consts.dart';
import 'bottom_sheet_handle.dart';

class CustomBottomSheet extends StatelessWidget {
  const CustomBottomSheet({
    Key? key,
    required List<Widget> children,
  })  : _children = children,
        super(key: key);

  final List<Widget> _children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(StyleConsts.bottomSheetRadius),
          topRight: Radius.circular(StyleConsts.bottomSheetRadius),
        ),
      ),
      child: SafeArea(
        top: false,
        left: false,
        right: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const BottomSheetHandle(),
            const SizedBox(height: StyleConsts.mediumMargin),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: _children,
            ),
          ],
        ),
      ),
    );
  }
}
