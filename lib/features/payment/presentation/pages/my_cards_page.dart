import 'package:credit_card_type_detector/credit_card_type_detector.dart';
import 'package:credit_card_type_detector/models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../core/enums/confirmation_action.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../domain/entities/credit_card.dart';
import '../bloc/card_operation_bloc.dart';
import '../bloc/cards_bloc.dart';
import '../widgets/edit_card_bottom_sheet.dart';
import '../widgets/new_card_bottom_sheet.dart';
import 'my_cards_page.ui.dart';

class MyCardsPage extends StatefulWidget {
  static const String routeName = '/myCards';

  const MyCardsPage({Key? key}) : super(key: key);

  @override
  MyCardsPageController createState() => MyCardsPageController();
}

class MyCardsPageController extends State<MyCardsPage> {
  CardsBloc? cardsBloc;
  late GetStorageController controller;
  late ScrollController scrollController;
  AppLocalizations? locale;
  @override
  void initState() {
    super.initState();
    _initComponent();
  }

  void _initComponent() {
    scrollController = ScrollController();
    Future.delayed(Duration.zero, () {
      controller = Get.put(GetStorageController());

      cardsBloc!.add(GetCardsEvent(
        controller.getUserId,
      ));
    });

    scrollController.addListener(_onScroll);
  }

  @override
  Widget build(BuildContext context) {
    cardsBloc = BlocProvider.of<CardsBloc>(
      context,
      listen: false,
    );
    locale = AppLocalizations.of(context);
    return MyCardsPageView(this);
  }

  void onCardLongPress(CreditCard card, int index) {
    showMaterialModalBottomSheet(
      backgroundColor: Colors.transparent,
      context: context,
      builder: (lcontext) => EditCardBottomSheet(
        onEditClicked: () {
          Navigator.of(context).pop();
          isCardInfoSet = false;

          showMaterialModalBottomSheet(
            backgroundColor: Colors.transparent,
            context: context,
            builder: (context) => NewCardBottomSheet(
              cardInfo: card,
              cardIndex: index,
            ),
          );
        },
        onDeleteClicked: () {
          AppUtil.showConfirmBottomSheet(
            context,
            confirmationAction: ConfirmationAction.delete,
            title: locale!.delete,
            message: locale!.areYouSureYouWantToDeleteThisCard,
            yesTitle: locale!.delete,
            noTitle: locale!.back,
            yesAction: () {
              Navigator.of(context).pop();
              AppUtil.showLoading(context);
              context.read<CardOperationBloc>().add(
                    DeleteCardEvent(
                      context,
                      card.id,
                    ),
                  );
            },
            noAction: () {},
          );
        },
      ),
    );
  }

  void onNewCardTap() {
    showMaterialModalBottomSheet(
      backgroundColor: Colors.transparent,
      context: context,
      builder: (context) => NewCardBottomSheet(),
    );
  }

  void cardOperationHandler(BuildContext context, CardOperationState cOpState) {
    if (cOpState is CardOperationError) {
      AppUtil.popLoading(context);
      AppUtil.showToast(AppUtil.mapFailureToMessage(context, cOpState.failure));
    }

    if (cOpState is CardOperationLoaded) {
      AppUtil.popLoading(context);
      cardsBloc!.add(GetCardsEvent(
        controller.getUserId,
      ));
    }
  }

  onRetry() {
    cardsBloc!.add(GetCardsEvent(
      controller.getUserId,
    ));
  }

  void _onScroll() {
    if (AppUtil.isAtBottomOfPage(scrollController) && cardsBloc!.hasMore) {
      cardsBloc!.add(GetNextCardsEvent(controller.getUserId));
    }
  }

  Future<void> onRefresh() async {
    cardsBloc!.add(GetCardsEvent(
      controller.getUserId,
    ));
  }
}

// extension CardName on CreditCardType {
//   String toNameString() {
//     switch (this) {
//       case CreditCardType.amex:
//         return "American Express";
//       case CreditCardType.dinersclub:
//         return "Diners Club";
//       case CreditCardType.discover:
//         return "Discover";
//       case CreditCardType.elo:
//         return "Elo";
//       case CreditCardType.hiper:
//         return "Hiper";
//       case CreditCardType.hipercard:
//         return "Hipercard";
//       case CreditCardType.jcb:
//         return "JCB";
//       case CreditCardType.maestro:
//         return "Maestro";
//       case CreditCardType.mastercard:
//         return "Mastercard";
//       case CreditCardType.mir:
//         return "Mir";
//       case CreditCardType.unionpay:
//         return "UnionPay";
//       case CreditCardType.visa:
//         return "Visa";
//       default:
//         return "";
//     }
//   }
// }
