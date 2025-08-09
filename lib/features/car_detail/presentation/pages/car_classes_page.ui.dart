import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/http_error_widget.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../../../../core/widgets/widget_view.dart';
import '../bloc/car_classes_bloc.dart';
import '../widgets/car_class_header_item.dart';
import '../widgets/class_widget.dart';
import 'car_classes_page.dart';

class CarClassesPageView extends StatelessView<CarClassesPage> {
  const CarClassesPageView(CarClassesPage widget, {Key? key})
      : super(widget, key: key);

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);

    final pageTitle = AppLocalizations.of(context)!.carCategories;
    return AdaptiveScaffold(
      appBar: AndroidAppBar(
        title: pageTitle,
        leading: CustomBackButton(context),
      ),
      cupertinoNavBar: IOSNavigationBar(
        title: pageTitle,
        leading: CustomBackButton(context),
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            child: BlocBuilder<CarClassesBloc, CarClassesState>(
              builder: (context, state) {
                if (state is CarClassesLoading) {
                  return const CustomLoadingWidget(pop: true);
                } else if (state is CarClassesLoaded) {
                  return ListView(
                    padding: const EdgeInsets.all(StyleConsts.margin),
                    children: [
                      Container(
                        decoration: StyleConsts.universalDecoration,
                        margin: const EdgeInsetsDirectional.only(bottom: 18),
                        child: Column(
                          children: <Widget>[
                            CarClassItemHeader(locale: locale),
                            ListView.builder(
                              itemCount: state.carClasses.content!.length,
                              padding: EdgeInsets.zero,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) => ClassWidget(
                                carClass: state.carClasses.content![index],
                              ),
                            )
                          ],
                        ),
                      )
                    ],
                  );
                } else if (state is CarClassesError) {
                  return HttpErrorWidget(
                    failure: state.failure,
                    onRetry: () {
                      context.read<CarClassesBloc>().add(
                            const GetCarClassesEvent(),
                          );
                    },
                  );
                } else {
                  return const Offstage();
                }
              },
            ),
          )
        ],
      ),
    );
  }
}
