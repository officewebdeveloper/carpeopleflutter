import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/time_util.dart';

class NotificationTopRow extends StatelessWidget {
  const NotificationTopRow({
    Key? key,
    required String title,
    required DateTime timeAgo,
    required bool isNew,
  })  : _title = title,
        _timeAgo = timeAgo,
        _isNew = isNew,
        super(key: key);

  final String _title;
  final DateTime _timeAgo;
  final bool _isNew;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            children: [
              _Title(title: _title),
              const _Dot(),
              _TimeAgo(timeAgo: _timeAgo),
              const SizedBox(width: 6),
            ],
          ),
        ),
        if (_isNew) const _NewBadge()
      ],
    );
  }
}

class _NewBadge extends StatelessWidget {
  const _NewBadge({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 14,
      decoration: BoxDecoration(
        color: AppColors.greenColor,
        borderRadius: BorderRadius.circular(6.5),
      ),
      padding: const EdgeInsetsDirectional.only(
        top: 1.9,
      ),
      child: Center(
        child: Text(
          AppLocalizations.of(context)!.newTag,
          style: TextStyles.textSmallBold.copyWith(
            fontSize: 8,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

class _Title extends StatelessWidget {
  const _Title({
    Key? key,
    required String title,
  })  : _title = title,
        super(key: key);

  final String _title;

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: Text(
        _title,
        style: TextStyles.textMediumBold,
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
      ),
    );
  }
}

class _TimeAgo extends StatelessWidget {
  const _TimeAgo({
    Key? key,
    required DateTime timeAgo,
  })  : _timeAgo = timeAgo,
        super(key: key);

  final DateTime _timeAgo;

  @override
  Widget build(BuildContext context) {
    return Text(
      TimeUtil.getTimeAgo(AppLocalizations.of(context)!, _timeAgo),
      style: TextStyles.textSmall.copyWith(color: AppColors.textTitleColor),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 4,
      height: 4,
      margin: const EdgeInsetsDirectional.only(start: 4, end: 4),
      decoration: const BoxDecoration(
        color: AppColors.textTitleColor,
        shape: BoxShape.circle,
      ),
    );
  }
}
