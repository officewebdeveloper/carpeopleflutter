import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/util/app_util.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../domain/entities/swap_request.dart';
import '../bloc/send_swap_request_bloc.dart';
import '../bloc/swap_operation_bloc.dart';
import 'swap_request_received_step_two.ui.dart';
import 'swap_request_step_two.dart';

class SwapRequestReceivedStepTwo extends StatefulWidget {
  final Function goBack;
  final SwapRequest? swapReq;
  const SwapRequestReceivedStepTwo({
    Key? key,
    required this.goBack,
    required this.swapReq,
  }) : super(key: key);

  @override
  State<SwapRequestReceivedStepTwo> createState() =>
      SwapRequestReceivedStepTwoController();
}

class SwapRequestReceivedStepTwoController
    extends State<SwapRequestReceivedStepTwo> {
  AppLocalizations? locale;
  CarConditionType? bodyCondition;

  CarConditionType? wheelCondition;

  bool? interiorImperfections = false;

  final formKey = GlobalKey<FormBuilderState>();

  String bodyInitialScratch = "";
  String bodyInitialDent = "";
  String wheelInitialScratch = "";
  String wheelInitialDent = "";
  String interiorInitial = "";
  CarAd? carAd;

  @override
  void initState() {
    super.initState();
    _initComponent();
  }

  void _initComponent() {
    carAd = widget.swapReq!.receiverSwapAdReq;

    if (carAd!.carCondition != null) {
      bodyCondition = carAd!.carCondition!.bodyCondition.toCarCondition();
      wheelCondition = carAd!.carCondition!.wheelsCondition.toCarCondition();
      interiorImperfections =
          carAd!.carCondition!.interiorCondition.toCarCondition() ==
              CarConditionType.IMPERFECTIONS;
      if (bodyCondition == CarConditionType.SCRATCHES) {
        bodyInitialScratch = carAd!.carCondition!.bodyAbout ?? "";
      } else if (bodyCondition == CarConditionType.DENTS) {
        bodyInitialDent = carAd!.carCondition!.bodyAbout ?? "";
      }
      if (wheelCondition == CarConditionType.SCRATCHES) {
        wheelInitialScratch = carAd!.carCondition!.wheelsAbout ?? "";
      } else if (wheelCondition == CarConditionType.DENTS) {
        wheelInitialDent = carAd!.carCondition!.wheelsAbout ?? "";
      }
      interiorInitial = carAd!.carCondition!.interiorAbout ?? "";
    }
  }

  @override
  Widget build(BuildContext context) {
    locale = AppLocalizations.of(context);
    return SwapRequestReceivedStepTwoView(this);
  }

  void onConfirmTap() {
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
                      carAd!.id,
                      {
                        "bodyCondition": bodyCondition?.convertToString(),
                        "bodyAbout": bodyConditionStr,
                        "wheelsCondition": wheelCondition?.convertToString(),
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

  void onBackTap() {
    widget.goBack();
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

  void onInteriorImperfectionsTap() {
    setState(() {
      if (interiorImperfections == null ||
          (interiorImperfections != null && !interiorImperfections!)) {
        interiorImperfections = true;
      }
    });
  }

  void noImperfections() {
    setState(() {
      if (interiorImperfections == null ||
          (interiorImperfections != null && interiorImperfections!)) {
        interiorImperfections = false;
      }
    });
  }

  String? wheelsDentsValidator(value) {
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

  void wheelsDents() {
    setState(() {
      if (wheelCondition != CarConditionType.DENTS) {
        wheelCondition = CarConditionType.DENTS;
      }
    });
  }

  String? wheelsScratchesValidator(value) {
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

  void wheelsScratches() {
    setState(() {
      if (wheelCondition != CarConditionType.SCRATCHES) {
        wheelCondition = CarConditionType.SCRATCHES;
      }
    });
  }

  void wheelsNoScratches() {
    setState(() {
      if (wheelCondition != CarConditionType.NO_SCRATCHES) {
        wheelCondition = CarConditionType.NO_SCRATCHES;
      }
    });
  }

  String? bodyConditionDentsValidator(value) {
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

  void bodyConditionDents() {
    setState(() {
      if (bodyCondition != CarConditionType.DENTS) {
        bodyCondition = CarConditionType.DENTS;
      }
    });
  }

  String? bodyConditionScratchesValidator(value) {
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

  void bodyConditionScratches() {
    setState(() {
      if (bodyCondition != CarConditionType.SCRATCHES) {
        bodyCondition = CarConditionType.SCRATCHES;
      }
    });
  }

  void bodyConditionNoScratches() {
    setState(() {
      if (bodyCondition != CarConditionType.NO_SCRATCHES) {
        bodyCondition = CarConditionType.NO_SCRATCHES;
      }
    });
  }

  void sendSwapRequestStateHanlder(
    BuildContext context,
    SendSwapRequestState state,
  ) {
    if (state is UpdateCarConditionError) {
      AppUtil.popLoading(context);
      AppUtil.showFailureToast(context, state.failure);
    }

    if (state is UpdateCarConditionLoaded) {
      try {
        AppUtil.popLoading(context);
        AppUtil.popLoading(context);
        AppUtil.showLoading(context);
        BlocProvider.of<SwapOperationBloc>(context)
            .add(PostConfirmSwapOperationEvent(
          widget.swapReq!.id,
          widget.swapReq!.senderSwapAdReq!.user!.fullName,
          true,
        ));
      } catch (e, s) {
        AppUtil.captureException(e, stackTrace: s);
      }
    }
  }
}
