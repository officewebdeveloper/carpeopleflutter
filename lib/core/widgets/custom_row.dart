import 'package:flutter/widgets.dart';

import '../models/horizontal_margin.dart';
export '../models/horizontal_margin.dart';

class CustomRow extends StatelessWidget {
  final HorizontalMargin horizontalMargin;
  final Widget child;
  const CustomRow({
    Key? key,
    required this.horizontalMargin,
    required this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: horizontalMargin.start),
        Expanded(child: child),
        SizedBox(width: horizontalMargin.end),
      ],
    );
  }
}
