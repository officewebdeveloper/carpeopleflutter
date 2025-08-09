import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_field_decoration.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/bottom_sheet_handle.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_image.dart';
import '../../../../core/widgets/custom_row.dart';
import '../../../../core/widgets/verified.dart';
import '../../../swap/domain/entities/swap_request.dart';
import '../bloc/rate_bloc.dart';

class RatingBottomSheet extends StatefulWidget {
  final SwapRequest? request;
  final bool isMe;
  final bool? isFromSwappedCars;
  final int? index;

  const RatingBottomSheet({
    Key? key,
    required this.request,
    required this.isMe,
    this.isFromSwappedCars,
    this.index,
  }) : super(key: key);

  @override
  State<RatingBottomSheet> createState() => _RatingBottomSheetState();
}

class _RatingBottomSheetState extends State<RatingBottomSheet> {
  TextEditingController? _commentController;
  int _carRate = 0;

  @override
  void initState() {
    super.initState();
    _commentController = TextEditingController();
  }

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return BlocListener<RateBloc, RateState>(
      listener: rateStateHandler,
      child: AnimatedPadding(
        duration: const Duration(milliseconds: AppConsts.animationDefault),
        padding:
            EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: SingleChildScrollView(
          controller: ModalScrollController.of(context),
          child: Material(
            color: Colors.transparent,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(StyleConsts.bottomSheetRadius),
                  topRight: Radius.circular(StyleConsts.bottomSheetRadius),
                ),
              ),
              child: SafeArea(
                top: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    const BottomSheetHandle(),
                    const SizedBox(height: StyleConsts.padding),
                    _Header(widget: widget, locale: locale),
                    SizedBox(
                      width: 76,
                      child: Stack(
                        children: [
                          Container(
                            width: 70,
                            height: 70,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.black.withOpacity(0.1),
                              ),
                            ),
                            child: ClipOval(
                              child: CustomImage(
                                imageUrl: AppUtil.resizeProfileImage(
                                  70,
                                  widget.isMe
                                      ? widget.request!.receiverSwapAdReq!.user!
                                          .profileImageAddress!
                                      : widget.request!.senderSwapAdReq!.user!
                                          .profileImageAddress!,
                                ),
                                width: 70,
                                height: 70,
                                placeHolder: Image.asset(
                                  AppImages.placeHolder,
                                  fit: BoxFit.cover,
                                  width: 70,
                                  height: 70,
                                ),
                              ),
                            ),
                          ),
                          Verified(
                            verified: widget.isMe &&
                                AppUtil.isUserVerified(
                                  widget.request!.receiverSwapAdReq!.user,
                                ),
                            end: 1,
                            iconSize: 28,
                          ),
                          Verified(
                            verified: !widget.isMe &&
                                AppUtil.isUserVerified(
                                  widget.request!.senderSwapAdReq!.user,
                                ),
                            end: 0,
                            iconSize: 28,
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: StyleConsts.mediumMargin),
                    Container(
                      alignment: Alignment.center,
                      margin: const EdgeInsetsDirectional.only(
                        bottom: StyleConsts.margin,
                      ),
                      child: Text(
                        locale.rateHost,
                        style: TextStyles.textTitleMediumBold,
                      ),
                    ),
                    Container(
                      alignment: Alignment.center,
                      child: RatingBar(
                        itemSize: 24,
                        initialRating: 0,
                        onRatingUpdate: (value) {
                          _carRate = value.toInt();
                        },
                        ratingWidget: RatingWidget(
                          full: const Icon(
                            Icons.star_rounded,
                            color: AppColors.starColor,
                          ),
                          empty: const Icon(
                            Icons.star_outline_rounded,
                            color: AppColors.starColor,
                          ),
                          half: const Icon(
                            Icons.star,
                            color: AppColors.starColor,
                          ),
                        ),
                      ),
                    ),
                    const CustomDivider(
                      verticalMargin: VerticalMargin.symmetric(
                        margin: StyleConsts.padding,
                      ),
                    ),
                    Form(
                      key: _formKey,
                      autovalidateMode: AutovalidateMode.disabled,
                      child: Row(
                        children: [
                          const SizedBox(width: StyleConsts.padding),
                          Expanded(
                            child: TextFormField(
                              controller: _commentController,
                              maxLines: 6,
                              buildCounter: (context,
                                  {int? currentLength,
                                  bool? isFocused,
                                  maxLength}) {
                                return const Offstage();
                              },
                              validator: (value) {
                                if (value!.trim().isEmpty) {
                                  return '${locale.pleaseTellEveryoneHowWasYourExp} ${_getUsername()}';
                                }

                                return null;
                              },
                              style: TextStyles.textSmall,
                              decoration:
                                  TextFieldDecoration.inputDecorationBig(
                                context,
                                '${locale.pleaseTellEveryoneHowWasYourExp} ${_getUsername()}',
                                borderColor: null,
                              ),
                            ),
                          ),
                          const SizedBox(width: StyleConsts.padding),
                        ],
                      ),
                    ),
                    const CustomDivider(
                      verticalMargin: VerticalMargin.symmetric(
                        margin: StyleConsts.padding,
                      ),
                    ),
                    CustomRow(
                      horizontalMargin: const HorizontalMargin.symmetric(
                        margin: StyleConsts.padding,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Expanded(
                            child: CustomButton(
                              onTap: () {
                                Navigator.of(context).pop();
                              },
                              title: locale.cancel,
                              width: double.infinity,
                              margin: const EdgeInsetsDirectional.only(
                                end: StyleConsts.margin,
                              ),
                              color: AppColors.lightButtonBG,
                              textColor: AppColors.textSubtitleColor,
                            ),
                          ),
                          Expanded(
                            child: CustomButton(
                              onTap: () {
                                try {
                                  if (_formKey.currentState!.validate()) {
                                    if (widget.isMe) {
                                      AppUtil.showLoading(context);
                                      context
                                          .read<RateBloc>()
                                          .add(PostRateEvent(
                                            widget.request!.receiverSwapAdReq!
                                                .user!.id,
                                            widget.request!.senderSwapAdReq!
                                                .user!.id,
                                            _commentController!.text.trim(),
                                            _carRate,
                                            widget.request!.id,
                                          ));
                                    } else {
                                      AppUtil.showLoading(context);
                                      context
                                          .read<RateBloc>()
                                          .add(PostRateEvent(
                                            widget.request!.senderSwapAdReq!
                                                .user!.id,
                                            widget.request!.receiverSwapAdReq!
                                                .user!.id,
                                            _commentController!.text.trim(),
                                            _carRate,
                                            widget.request!.id,
                                          ));
                                    }
                                  }
                                } catch (e, s) {
                                  AppUtil.captureException(e, stackTrace: s);
                                }
                              },
                              title: locale.submit,
                              width: double.infinity,
                              margin: const EdgeInsetsDirectional.only(
                                start: StyleConsts.margin,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: StyleConsts.padding),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  String? _getUsername() {
    return widget.isMe
        ? widget.request!.receiverSwapAdReq!.user!.fullName
        : widget.request!.senderSwapAdReq!.user!.fullName;
  }

  void rateStateHandler(BuildContext context, RateState state) {
    if (state is RateError) {
      Navigator.of(context).pop();
      AppUtil.showFailureToast(context, state.failure);
    }

    if (state is RateLoaded) {
      Navigator.of(context).pop(true);
      Navigator.of(context).pop(true);
      AppUtil.showToast(AppLocalizations.of(context)!.ratedSuccessfuly);
    }
  }
}

class _Header extends StatelessWidget {
  const _Header({
    Key? key,
    required this.widget,
    required this.locale,
  }) : super(key: key);

  final RatingBottomSheet widget;
  final AppLocalizations locale;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Row(
          children: <Widget>[
            const SizedBox(width: StyleConsts.mediumMargin),
            Expanded(
              child: Text(
                "${locale.howWasYourExperienceWith} ${widget.isMe ? widget.request!.receiverSwapAdReq!.user!.fullName : widget.request!.senderSwapAdReq!.user!.fullName}?",
                style: TextStyles.textTitleMediumBold,
              ),
            ),
            const SizedBox(width: StyleConsts.mediumMargin),
          ],
        ),
        const CustomDivider(
          verticalMargin: VerticalMargin.symmetric(margin: StyleConsts.padding),
        ),
      ],
    );
  }
}
