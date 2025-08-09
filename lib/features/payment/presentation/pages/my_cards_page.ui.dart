import 'package:credit_card_type_detector/constants.dart';
import 'package:credit_card_type_detector/credit_card_type_detector.dart';
import 'package:credit_card_type_detector/models.dart';
import 'package:credit_card_validator/credit_card_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/custom_error_widget.dart';
import '../../../../core/widgets/custom_footer.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/custom_refreshable_list_builder.dart';
import '../../../../core/widgets/http_error_widget.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../../../../core/widgets/pagination_loading.dart';
import '../../../../core/widgets/widget_view.dart';
import '../bloc/card_operation_bloc.dart';
import '../bloc/cards_bloc.dart';
import '../widgets/card_item.dart';
import 'my_cards_page.dart';

class MyCardsPageView extends WidgetView<MyCardsPage, MyCardsPageController> {
  const MyCardsPageView(MyCardsPageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: AndroidAppBar(
        title: state.locale!.myCards,
        leading: CustomBackButton(context),
      ),
      cupertinoNavBar: IOSNavigationBar(
        title: state.locale!.myCards,
        leading: CustomBackButton(context),
      ),
      body: BlocListener<CardOperationBloc, CardOperationState>(
        listener: state.cardOperationHandler,
        child: SafeArea(
          child: BlocBuilder<CardsBloc, CardsState>(
            builder: (context, cardsState) {
              if (cardsState is CardsLoading) {
                return const CustomLoadingWidget(pop: true);
              } else if (cardsState is CardsLoaded ||
                  cardsState is CardsNextLoading) {
                return Column(
                  children: <Widget>[
                    Expanded(
                      child: state.cardsBloc!.cards.isNotEmpty
                          ? CustomRefreshableListBuilder(
                              onRefresh: state.onRefresh,
                              padding: const EdgeInsets.only(
                                top: StyleConsts.margin,
                                bottom: 20,
                              ),
                              controller: state.scrollController,
                              itemCount: state.cardsBloc!.hasMore
                                  ? state.cardsBloc!.cards.length + 1
                                  : state.cardsBloc!.cards.length,
                              builder: (context, index) {
                                if (index >= state.cardsBloc!.cards.length) {
                                  return const PaginationLoading();
                                } else {
                                  final CreditCardValidator ccValidator =
                                      CreditCardValidator();
                                  final ccNumResult = ccValidator.validateCCNum(
                                    state.cardsBloc!.cards[index].cardNumber!,
                                  );
                                  return CardItem(
                                    cardTitle: ccNumResult.ccType.prettyType,
                                    cardNumber: state
                                        .cardsBloc!.cards[index].cardNumber,
                                    holderName: state
                                        .cardsBloc!.cards[index].cardHolderName,
                                    expirationDate: state
                                        .cardsBloc!.cards[index].expirationDate,
                                    cardColor:
                                        ccNumResult.ccType.type == TYPE_VISA
                                            ? AppColors.visaCardColor
                                            : AppColors.mastercardColor,
                                    onTap: () => state.onCardLongPress(
                                      state.cardsBloc!.cards[index],
                                      index,
                                    ),
                                    onLongPress: () => state.onCardLongPress(
                                      state.cardsBloc!.cards[index],
                                      index,
                                    ),
                                  );
                                }
                              },
                            )
                          : Align(
                              alignment: Alignment.center,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CustomErrorWidget(
                                    svgImage: AppImages.vectorNoTransactionsYet,
                                    svgWidth: 240,
                                    svgHeight: 142,
                                    title: state.locale!.noCardsFound,
                                    message: state.locale!.noCardsFoundDetail,
                                    firstButtonTitle:
                                        state.locale!.addCreditCard,
                                    firstOnTap: state.onNewCardTap,
                                  ),
                                ],
                              ),
                            ),
                    ),
                    if (state.cardsBloc!.cards.isNotEmpty)
                      CustomFooter(
                        onTap: state.onNewCardTap,
                        title: state.locale!.addCreditCard,
                      ),
                  ],
                );
              } else if (cardsState is CardsError) {
                return HttpErrorWidget(
                  failure: cardsState.failure,
                  onRetry: state.onRetry,
                );
              } else {
                return const Offstage();
              }
            },
          ),
        ),
      ),
    );
  }
}
