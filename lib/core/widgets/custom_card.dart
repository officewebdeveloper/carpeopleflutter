import 'package:flutter/material.dart';

import '../styles/style_consts.dart';

class CustomCard extends StatelessWidget {
  final List<Widget> children;
  final double? height;
  final double width;
  final double topMargin;
  final double bottomMargin;
  final double bottomPadding;
  final double topPadding;
  final BoxDecoration? decoration;

  const CustomCard({
    Key? key,
    this.topMargin = StyleConsts.margin,
    this.bottomMargin = 0,
    required this.children,
    this.bottomPadding = StyleConsts.mediumMargin,
    this.topPadding = StyleConsts.mediumMargin,
    this.height,
    this.width = double.infinity,
    this.decoration,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: topMargin),
        Container(
          decoration: decoration ?? StyleConsts.defaultDecoration,
          width: width,
          height: height,
          child: Column(
            children: <Widget>[
              SizedBox(
                height: topPadding,
              ),
              Container(
                alignment: Alignment.centerLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: children,
                ),
              ),
              SizedBox(
                height: bottomPadding,
              ),
            ],
          ),
        ),
        SizedBox(height: bottomMargin)
      ],
    );
  }
}
