import 'package:flutter/material.dart';

import '../colors/app_colors.dart';

class CustomRatingBar extends StatelessWidget {
  final Color? filledColor;
  final Color? hollowColor;
  final double? size;
  final int? rating;
  final bool? hasBackground;

  const CustomRatingBar({
    Key? key,
    required this.rating,
    this.filledColor,
    this.hollowColor,
    this.size,
    this.hasBackground,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<Widget> filled = [];
    final List<Widget> hollow = [];
    for (var i = 0; i < rating!; i++) {
      filled.add(_ratingFilled());
    }
    for (var i = 0; i < 5 - rating!; i++) {
      hollow.add(_ratingHollow());
    }
    return Container(
      decoration: hasBackground != null
          ? BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: Colors.white,
            )
          : null,
      height: 18,
      padding: hasBackground != null
          ? const EdgeInsetsDirectional.only(start: 4, end: 4)
          : null,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          ...filled,
          ...hollow,
        ],
      ),
    );
  }

  Widget _ratingFilled() {
    return Icon(
      Icons.star,
      color: filledColor ?? AppColors.starColor,
      size: size ?? 10,
    );
  }

  Widget _ratingHollow() {
    return Icon(
      Icons.star,
      color: hollowColor ?? AppColors.starDeactiveColor,
      size: size ?? 10,
    );
  }
}
