import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../core/styles/style_consts.dart';
import '../../../../../core/styles/text_styles.dart';
import '../../../../../core/widgets/custom_footer.dart';
import '../../../../../core/widgets/widget_view.dart';
import '../../bloc/new_add_blocs/check_files_bloc.dart';
import '../../bloc/new_add_blocs/delete_file_bloc.dart';
import '../../bloc/new_add_blocs/upload_ad_file_bloc.dart';
import '../picture_widgets/back_picture_box.dart';
import '../picture_widgets/back_seat_picture_box.dart';
import '../picture_widgets/front_picture_box.dart';
import '../picture_widgets/front_seat_picture_box.dart';
import '../picture_widgets/left_side_picture_box.dart';
import '../picture_widgets/main_picture_box.dart';
import '../picture_widgets/right_side_picture_box.dart';
import '../picture_widgets/video_box.dart';
import '../picture_widgets/wheel_picture_box.dart';
import '../step_header_widget.dart';
import '../stepper_button.dart';
import 'step_one_widget.dart';

class StepOneWidgeView
    extends WidgetView<StepOneWidget, StepOneWidgetController> {
  const StepOneWidgeView(StepOneWidgetController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: state.onBackPressed,
      child: Column(
        children: [
          StepHeaderWidget(
            step: widget.step,
          ),
          Expanded(
              child: ListView(
            children: [
              SizedBox(
                width: double.infinity,
                child: Column(
                  children: <Widget>[
                    Container(
                      decoration: StyleConsts.universalDecoration,
                      width: double.infinity,
                      margin: const EdgeInsetsDirectional.only(
                        top: StyleConsts.margin,
                        bottom: StyleConsts.mediumMargin,
                        start: StyleConsts.margin,
                        end: StyleConsts.margin,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          _StepTitle(locale: state.locale),
                          // ! MAIN PICTURE BOX
                          MainPictureBox(locale: state.locale!),
                          // ! FIRST ROW
                          Container(
                            margin: const EdgeInsetsDirectional.only(
                              top: StyleConsts.margin,
                              start: StyleConsts.mediumMargin,
                              end: StyleConsts.mediumMargin,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // ! FRONT PICTURE
                                FrontPictureBox(
                                  locale: state.locale!,
                                  boxHeight: state.boxHeight!,
                                ),
                                const SizedBox(width: StyleConsts.mediumMargin),
                                // ! BACK PICTURE
                                BackPictureBox(
                                  locale: state.locale!,
                                  boxHeight: state.boxHeight!,
                                ),
                              ],
                            ),
                          ),
                          // ! SECOND ROW
                          Container(
                            margin: const EdgeInsetsDirectional.only(
                              top: StyleConsts.margin,
                              start: StyleConsts.mediumMargin,
                              end: StyleConsts.mediumMargin,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // ! RIGHT SIDE PICTURE
                                RightSidePictureBox(
                                  locale: state.locale!,
                                  boxHeight: state.boxHeight!,
                                ),
                                const SizedBox(width: StyleConsts.mediumMargin),
                                // ! LEFT SIDE PICTURE
                                LeftSidePictureBox(
                                  locale: state.locale!,
                                  boxHeight: state.boxHeight!,
                                ),
                              ],
                            ),
                          ),
                          // ! THIRD ROW
                          Container(
                            margin: const EdgeInsetsDirectional.only(
                              top: StyleConsts.margin,
                              start: StyleConsts.mediumMargin,
                              end: StyleConsts.mediumMargin,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // ! FRONT SEAT
                                FrontSeatPictureBox(
                                  locale: state.locale!,
                                  boxHeight: state.boxHeight!,
                                ),
                                const SizedBox(width: StyleConsts.mediumMargin),
                                // ! BACK SEAT
                                BackSeatPictureBox(
                                  locale: state.locale!,
                                  boxHeight: state.boxHeight!,
                                ),
                              ],
                            ),
                          ),
                          // ! FOURTH ROW
                          Container(
                            margin: const EdgeInsetsDirectional.only(
                              top: StyleConsts.margin,
                              start: StyleConsts.mediumMargin,
                              end: StyleConsts.mediumMargin,
                              bottom: StyleConsts.mediumMargin,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // ! WHEEL
                                WheelPictureBox(
                                  locale: state.locale!,
                                  boxHeight: state.boxHeight!,
                                ),
                                const SizedBox(width: StyleConsts.mediumMargin),
                                // ! VIDEO
                                VideoBox(
                                  locale: state.locale!,
                                  mediaQuery: state.mediaQuery,
                                  boxHeight: state.boxHeight!,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          )),
          // ! NEXT BUTTON
          BlocListener<CheckFilesBloc, CheckFilesState>(
            listener: state.checkFilesStateHandler,
            child: BlocListener<UploadAdFileBloc, UploadAdFileState>(
              listener: state.uploadAdFileStateHandler,
              child: BlocListener<DeleteFileBloc, DeleteFileState>(
                listener: state.deleteFileStateHandler,
                child: StepperButton(
                  title: state.locale!.next,
                  onTapNext: state.onNextTap,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}

class _StepTitle extends StatelessWidget {
  const _StepTitle({
    Key? key,
    required AppLocalizations? locale,
  })  : _locale = locale,
        super(key: key);

  final AppLocalizations? _locale;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(
        top: StyleConsts.mediumMargin,
        end: StyleConsts.mediumMargin,
        start: StyleConsts.mediumMargin,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            _locale!.carPhotos,
            textAlign: TextAlign.justify,
            style: TextStyles.textMediumBold.copyWith(
              fontSize: 16,
            ),
          ),
          Text(
            _locale!.newCarInstructions,
            style: TextStyles.textSmall,
          ),
        ],
      ),
    );
  }
}
