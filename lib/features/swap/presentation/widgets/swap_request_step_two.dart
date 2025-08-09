// ignore_for_file: constant_identifier_names

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/util/app_util.dart';
import '../../data/models/swap_request_step_model.dart';
import '../bloc/send_swap_request_bloc.dart';
import '../cubit/swap_req_step_cubit.dart';
import 'swap_request_step_two.ui.dart';

class SwapRequestStepTwo extends StatefulWidget {
  final SwapReqStepModel swapReq;
  const SwapRequestStepTwo({
    Key? key,
    required this.swapReq,
  }) : super(key: key);

  @override
  State<SwapRequestStepTwo> createState() => SwapRequestStepTwoController();
}

class SwapRequestStepTwoController extends State<SwapRequestStepTwo> {
  AppLocalizations? locale;
  CarConditionType? bodyCondition;

  CarConditionType? wheelCondition;

  bool? interiorImperfections;

  final formKey = GlobalKey<FormBuilderState>();

  String bodyInitialScratch = "";
  String bodyInitialDent = "";
  String wheelInitialScratch = "";
  String wheelInitialDent = "";
  String interiorInitial = "";

  @override
  void initState() {
    super.initState();
    _initComponent();
  }

  @override
  Widget build(BuildContext context) {
    locale = AppLocalizations.of(context);
    return SwapRequestStepTwoView(this);
  }

  void bodyNoScratchesTap() {
    setState(() {
      if (bodyCondition != CarConditionType.NO_SCRATCHES) {
        bodyCondition = CarConditionType.NO_SCRATCHES;
      }
    });
  }

  void bodyScratchesTap() {
    setState(() {
      if (bodyCondition != CarConditionType.SCRATCHES) {
        bodyCondition = CarConditionType.SCRATCHES;
      }
    });
  }

  String? bodyScratchesValidator(value) {
    if (bodyCondition == CarConditionType.SCRATCHES) {
      if (value == null || value.isEmpty) {
        return locale!.pleaseDescribeTheSituation;
      } else if (value.length > 500) {
        return locale!.max500CharactersReached;
      } else {
        return null;
      }
    } else {
      return null;
    }
  }

  void bodyDentsTap() {
    setState(() {
      if (bodyCondition != CarConditionType.DENTS) {
        bodyCondition = CarConditionType.DENTS;
      }
    });
  }

  String? bodyDentsValidator(value) {
    if (bodyCondition == CarConditionType.DENTS) {
      if (value == null || value.isEmpty) {
        return locale!.pleaseDescribeTheSituation;
      } else if (value.length > 500) {
        return locale!.max500CharactersReached;
      } else {
        return null;
      }
    } else {
      return null;
    }
  }

  void onWheelNoScratcheTap() {
    setState(() {
      if (wheelCondition != CarConditionType.NO_SCRATCHES) {
        wheelCondition = CarConditionType.NO_SCRATCHES;
      }
    });
  }

  void onWheelScratchesTap() {
    setState(() {
      if (wheelCondition != CarConditionType.SCRATCHES) {
        wheelCondition = CarConditionType.SCRATCHES;
      }
    });
  }

  String? wheelScratchesValidator(value) {
    if (wheelCondition == CarConditionType.SCRATCHES) {
      if (value == null || value.isEmpty) {
        return locale!.pleaseDescribeTheSituation;
      } else if (value.length > 500) {
        return locale!.max500CharactersReached;
      } else {
        return null;
      }
    } else {
      return null;
    }
  }

  void onWeelConditionTap() {
    setState(() {
      if (wheelCondition != CarConditionType.DENTS) {
        wheelCondition = CarConditionType.DENTS;
      }
    });
  }

  String? wheelConditionValidator(value) {
    if (wheelCondition == CarConditionType.DENTS) {
      if (value == null || value.isEmpty) {
        return locale!.pleaseDescribeTheSituation;
      } else if (value.length > 500) {
        return locale!.max500CharactersReached;
      } else {
        return null;
      }
    } else {
      return null;
    }
  }

  void onNoInteriorImpecfectionsTap() {
    setState(() {
      if (interiorImperfections == null ||
          (interiorImperfections != null && interiorImperfections!)) {
        interiorImperfections = false;
      }
    });
  }

  void onInteriorImperfectionsTap() {
    setState(() {
      if (interiorImperfections == null ||
          (interiorImperfections != null && !interiorImperfections!)) {
        interiorImperfections = true;
      }
    });
  }

  String? interiorImperfectionsValidator(value) {
    if (interiorImperfections != null && interiorImperfections!) {
      if (value == null || value.isEmpty) {
        return locale!.pleaseDescribeTheSituation;
      } else if (value.length > 500) {
        return locale!.max500CharactersReached;
      } else {
        return null;
      }
    } else {
      return null;
    }
  }

  void _initComponent() {
    if (widget.swapReq.senderAd!.carCondition != null) {
      bodyCondition =
          widget.swapReq.senderAd!.carCondition!.bodyCondition.toCarCondition();
      wheelCondition = widget.swapReq.senderAd!.carCondition!.wheelsCondition
          .toCarCondition();
      interiorImperfections = widget
              .swapReq.senderAd!.carCondition!.interiorCondition
              .toCarCondition() ==
          CarConditionType.IMPERFECTIONS;
      if (bodyCondition == CarConditionType.SCRATCHES) {
        bodyInitialScratch =
            widget.swapReq.senderAd!.carCondition!.bodyAbout ?? "";
      } else if (bodyCondition == CarConditionType.DENTS) {
        bodyInitialDent =
            widget.swapReq.senderAd!.carCondition!.bodyAbout ?? "";
      }
      if (wheelCondition == CarConditionType.SCRATCHES) {
        wheelInitialScratch =
            widget.swapReq.senderAd!.carCondition!.wheelsAbout ?? "";
      } else if (wheelCondition == CarConditionType.DENTS) {
        wheelInitialDent =
            widget.swapReq.senderAd!.carCondition!.wheelsAbout ?? "";
      }
      interiorInitial =
          widget.swapReq.senderAd!.carCondition!.interiorAbout ?? "";
    }
  }

  void onNextTap() {
    try {
      formKey.currentState!.save();
      if (formKey.currentState!.validate()) {
        if (bodyCondition != null) {
          if (wheelCondition != null) {
            if (interiorImperfections != null) {
              String bodyConditionStr = "";
              String wheelConditionStr = "";
              String interiorConditionStr = "";

              if (bodyCondition == CarConditionType.SCRATCHES) {
                bodyConditionStr = (formKey.currentState!
                        .fields["bodyConditionScratch"]!.value as String)
                    .trim();
              } else if (bodyCondition == CarConditionType.DENTS) {
                bodyConditionStr = (formKey.currentState!
                        .fields["bodyConditionDetailDent"]!.value as String)
                    .trim();
              }

              if (wheelCondition == CarConditionType.SCRATCHES) {
                wheelConditionStr = (formKey.currentState!
                        .fields["wheelsDetailScratch"]!.value as String)
                    .trim();
              } else if (wheelCondition == CarConditionType.DENTS) {
                wheelConditionStr = (formKey.currentState!
                        .fields["wheelsDetailDent"]!.value as String)
                    .trim();
              }

              if (interiorImperfections != null && interiorImperfections!) {
                interiorConditionStr = (formKey.currentState!
                        .fields["interiorDetail"]!.value as String)
                    .trim();
              }

              AppUtil.showLoading(context);
              context.read<SendSwapRequestBloc>().add(
                    PostUpdateCarConditionEvent(
                      widget.swapReq.senderAd!.id,
                      {
                        "bodyCondition": bodyCondition!.convertToString(),
                        "bodyAbout": bodyConditionStr,
                        "wheelsCondition": wheelCondition!.convertToString(),
                        "wheelsAbout": wheelConditionStr,
                        "interiorCondition": interiorImperfections != null &&
                                interiorImperfections!
                            ? CarConditionType.IMPERFECTIONS.convertToString()
                            : CarConditionType.NO_IMPERFECTIONS
                                .convertToString(),
                        "interiorAbout": interiorConditionStr,
                      },
                    ),
                  );
            } else {
              AppUtil.showToast(locale!.pleaseSelectInteriorCondition);
            }
          } else {
            AppUtil.showToast(locale!.pleaseSelectWheelCondition);
          }
        } else {
          AppUtil.showToast(locale!.pleaseSelectBodyCondition);
        }
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void sendSwapRequestStateHandler(
      BuildContext context, SendSwapRequestState state) {
    if (state is UpdateCarConditionError) {
      AppUtil.popLoading(context);
      AppUtil.showFailureToast(context, state.failure);
    }

    if (state is UpdateCarConditionLoaded) {
      AppUtil.popLoading(context);
      context.read<SwapRequestStepCubit>().changeStep(
            SwapReqStepModel(
              step: 3,
              senderAd: state.carAd,
              receiverAd: widget.swapReq.receiverAd,
              fromToDate: widget.swapReq.fromToDate,
              calcSwap: widget.swapReq.calcSwap,
            ),
          );
    }
  }

  void onBackTap() {
    context.read<SwapRequestStepCubit>().changeStep(
          SwapReqStepModel(
            step: 1,
            senderAd: widget.swapReq.senderAd,
            receiverAd: widget.swapReq.receiverAd,
            fromToDate: widget.swapReq.fromToDate,
            calcSwap: widget.swapReq.calcSwap,
          ),
        );
  }
}

enum CarConditionType {
  NO_SCRATCHES,
  SCRATCHES,
  DENTS,
  NO_IMPERFECTIONS,
  IMPERFECTIONS,
}

extension CarConditionExtension on CarConditionType {
  String convertToString() {
    switch (this) {
      case CarConditionType.NO_SCRATCHES:
        return "NO_SCRATCHES";
      case CarConditionType.SCRATCHES:
        return "SCRATCHES";
      case CarConditionType.DENTS:
        return "DENTS";
      case CarConditionType.NO_IMPERFECTIONS:
        return "NO_IMPERFECTIONS";
      case CarConditionType.IMPERFECTIONS:
        return "IMPERFECTIONS";
      default:
        return '';
    }
  }
}

extension CarConditionConvert on String? {
  CarConditionType toCarCondition() {
    switch (this) {
      case "NO_SCRATCHES":
        return CarConditionType.NO_SCRATCHES;
      case "SCRATCHES":
        return CarConditionType.SCRATCHES;
      case "DENTS":
        return CarConditionType.DENTS;
      case "NO_IMPERFECTIONS":
        return CarConditionType.NO_IMPERFECTIONS;
      case "IMPERFECTIONS":
        return CarConditionType.IMPERFECTIONS;
      default:
        return CarConditionType.NO_SCRATCHES;
    }
  }
}
