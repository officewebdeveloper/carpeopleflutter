import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_row.dart';
import '../../../car_detail/presentation/pages/comments_page.dart';
import '../../../car_detail/presentation/widgets/comment_item_widget.dart';
import '../../domain/entities/comment.dart';

class ViewUserCommentsCard extends StatelessWidget {
  const ViewUserCommentsCard({
    Key? key,
    required AppLocalizations? locale,
    required this.userId,
    required this.comments,
  })  : _locale = locale,
        super(key: key);

  final AppLocalizations? _locale;
  final String userId;
  final List<Comment> comments;

  @override
  Widget build(BuildContext context) {
    return comments.isNotEmpty
        ? Container(
            margin: const EdgeInsetsDirectional.only(
              bottom: StyleConsts.margin,
              start: StyleConsts.margin,
              end: StyleConsts.margin,
            ),
            width: double.infinity,
            padding: const EdgeInsets.only(bottom: StyleConsts.padding),
            decoration: StyleConsts.defaultDecoration,
            child: Column(
              children: <Widget>[
                Container(
                  margin: const EdgeInsetsDirectional.only(
                      top: StyleConsts.mediumMargin),
                  alignment: Alignment.centerLeft,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      CustomRow(
                        horizontalMargin: const HorizontalMargin.symmetric(
                          margin: StyleConsts.mediumMargin,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _locale!.reviews,
                              textAlign: TextAlign.justify,
                              style: TextStyles.textTitleMediumBold,
                            ),
                            GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  CommentsPage.routeName,
                                  arguments: userId,
                                );
                              },
                              child: Text(
                                _locale!.seeAll,
                                style: TextStyles.textSmallBold.copyWith(
                                  color: AppColors.accentColor,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      const CustomDivider(
                        verticalMargin: VerticalMargin.symmetric(
                          margin: StyleConsts.padding,
                        ),
                      ),
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.zero,
                        itemCount: AppUtil.getRateCount(comments.length),
                        separatorBuilder: (context, index) {
                          return const SizedBox(height: StyleConsts.padding);
                        },
                        itemBuilder: (context, index) => CommentItemWidget(
                          comment: comments[index],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )
        : const Offstage();
  }
}
