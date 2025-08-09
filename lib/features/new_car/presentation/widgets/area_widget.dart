import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/widgets/custom_drop_down.dart';
import '../../domain/entities/area.dart';
import '../pages/select_area_page.dart';

class AreaWidget extends StatefulWidget {
  final Area? initialValue;
  final Function(Area? area) areaCallback;
  final bool setError;
  const AreaWidget({
    Key? key,
    required this.areaCallback,
    this.initialValue,
    this.setError = false,
  }) : super(key: key);

  @override
  State<AreaWidget> createState() => _AreaWidgetState();
}

class _AreaWidgetState extends State<AreaWidget> {
  Area? _area;

  @override
  void initState() {
    super.initState();
    if (widget.initialValue != null) {
      _area = widget.initialValue;
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomDropDown(
      topMargin: 0,
      title: AppLocalizations.of(context)!.myArea,
      hint: _area == null
          ? AppLocalizations.of(context)!.selectTheAreaYouLiveIn
          : _area?.content ?? "",
      hintColor: _area == null
          ? AppColors.hintInputTextColor
          : AppColors.textSubtitleColor,
      titleStartMargin: StyleConsts.padding,
      setError: widget.setError,
      onTap: () {
        Navigator.of(context)
            .pushNamed(
          SelectAreaPage.routeName,
        )
            .then((value) {
          if (value != null) {
            setState(() {
              _area = value as Area;
              widget.areaCallback(_area);
            });
          }
        });
      },
    );
  }
}
