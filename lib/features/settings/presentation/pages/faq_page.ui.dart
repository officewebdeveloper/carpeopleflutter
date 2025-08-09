import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/custom_error_widget.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/http_error_widget.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../../../../core/widgets/pagination_loading.dart';
import '../../../../core/widgets/widget_view.dart';
import '../bloc/faqs_list_bloc.dart';
import '../widgets/faq_item.dart';
import 'faq_page.dart';

class FaqPageView extends WidgetView<FaqPage, FaqPageController> {
  const FaqPageView(FaqPageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: AndroidAppBar(
        title: state.locale!.faq,
        leading: CustomBackButton(context),
      ),
      cupertinoNavBar: IOSNavigationBar(
        title: state.locale!.faq,
        leading: CustomBackButton(context),
      ),
      body: BlocBuilder<FaqsListBloc, FaqsListState>(
        builder: (context, faqState) {
          if (faqState is FaqsListLoading) {
            return const CustomLoadingWidget(pop: true);
          } else if (faqState is FaqsListLoaded ||
              faqState is FaqsNextListLoading) {
            return state.faqsListBloc.faqs.isNotEmpty
                ? ListView.builder(
                    padding: const EdgeInsetsDirectional.only(
                      top: StyleConsts.margin,
                      bottom: StyleConsts.padding,
                    ),
                    controller: state.scrollController,
                    itemCount: state.faqsListBloc.hasMore
                        ? state.faqsListBloc.faqs.length + 1
                        : state.faqsListBloc.faqs.length,
                    itemBuilder: (context, index) =>
                        index >= state.faqsListBloc.faqs.length
                            ? const PaginationLoading()
                            : FaqItem(
                                locale: state.locale!,
                                title: state.faqsListBloc.faqs[index].question,
                                detail: state.faqsListBloc.faqs[index].answer,
                                isCollapsed: state.openFaq == index,
                                index: index,
                                onFaqItemTap: () => state.onFaqItemTap(index),
                              ),
                  )
                : CustomErrorWidget(
                    svgImage: AppImages.vectorNoAdsFound,
                    svgWidth: 210,
                    svgHeight: 145,
                    title: state.locale!.noItemsFound,
                    message: '',
                  );
          } else if (faqState is FaqsListError) {
            return HttpErrorWidget(
              failure: faqState.failure,
              onRetry: state.onRetry,
            );
          } else {
            return const Offstage();
          }
        },
      ),
    );
  }
}
