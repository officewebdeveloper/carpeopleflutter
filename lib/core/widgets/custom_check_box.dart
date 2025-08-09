import 'package:flutter/material.dart';

import '../app_constants/app_images.dart';
import '../colors/app_colors.dart';
import '../styles/style_consts.dart';
import '../styles/text_styles.dart';

class CustomCheckbox extends StatefulWidget {
  final bool isChecked;
  final Function(bool state) onChange;
  final bool isRound;
  final bool liveUpdate;
  final String? text;
  const CustomCheckbox({
    Key? key,
    required this.isChecked,
    required this.onChange,
    this.isRound = false,
    this.liveUpdate = false,
    this.text,
  }) : super(key: key);

  @override
  State<CustomCheckbox> createState() => _CustomCheckboxState();
}

class _CustomCheckboxState extends State<CustomCheckbox> {
  late bool isChecked;
  @override
  void initState() {
    super.initState();
    isChecked = widget.isChecked;
  }

  @override
  Widget build(BuildContext context) {
    if (widget.liveUpdate) {
      isChecked = widget.isChecked;
    }
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: !widget.liveUpdate
          ? () {
              setState(() {
                isChecked = !isChecked;
                widget.onChange(isChecked);
              });
            }
          : null,
      child: Row(
        mainAxisSize: widget.text == null ? MainAxisSize.min : MainAxisSize.max,
        children: [
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              color: isChecked ? AppColors.accentColor : AppColors.inputBGColor,
              borderRadius: widget.isRound
                  ? null
                  : BorderRadius.circular(StyleConsts.checkboxRadius),
              shape: widget.isRound ? BoxShape.circle : BoxShape.rectangle,
            ),
            child: Center(
              child: Image.asset(
                AppImages.tick,
                width: 11,
                height: 8,
                color: isChecked ? Colors.white : Colors.transparent,
                fit: BoxFit.cover,
              ),
            ),
          ),
          if (widget.text != null) const SizedBox(width: 8),
          if (widget.text != null)
            Expanded(
              child: Text(
                widget.text!,
                style: TextStyles.textSmall.copyWith(fontSize: 10),
                overflow: TextOverflow.ellipsis,
              ),
            )
        ],
      ),
    );
  }
}
