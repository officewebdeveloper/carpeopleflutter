import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/util/app_util.dart';
import '../bloc/faqs_list_bloc.dart';
import 'faq_page.ui.dart';

class FaqPage extends StatefulWidget {
  static const String routeName = '/faqPage';

  const FaqPage({Key? key}) : super(key: key);

  @override
  State<FaqPage> createState() => FaqPageController();
}

class FaqPageController extends State<FaqPage> {
  late FaqsListBloc faqsListBloc;
  late ScrollController scrollController;
  int openFaq = -1;

  AppLocalizations? locale;

  @override
  void initState() {
    super.initState();
    _initComponent();
  }

  void _initComponent() {
    scrollController = ScrollController();
    Future.delayed(
      Duration.zero,
      () {
        faqsListBloc.add(const GetFaqsListEvent());
      },
    );

    scrollController.addListener(_onScroll);
  }

  @override
  Widget build(BuildContext context) {
    faqsListBloc = BlocProvider.of<FaqsListBloc>(
      context,
      listen: false,
    );
    locale = AppLocalizations.of(context)!;

    return FaqPageView(this);
  }

  void onFaqItemTap(int index) {
    setState(() {
      openFaq = openFaq == index ? -1 : index;
    });
  }

  void _onScroll() {
    if (AppUtil.isAtBottomOfPage(scrollController) && faqsListBloc.hasMore) {
      faqsListBloc.add(const GetNextFaqsListEvent());
    }
  }

  void onRetry() {
    faqsListBloc.add(const GetFaqsListEvent());
  }
}
