import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_field_decoration.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_error_widget.dart';
import '../../../../core/widgets/custom_icon.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/http_error_widget.dart';
import '../../../../core/widgets/widget_view.dart';
import '../../../car_detail/presentation/bloc/areas_bloc.dart';
import '../../domain/entities/area.dart';
import '../widgets/car_brand_item.dart';
import 'select_area_page.dart';

class SelectAreaPageView
    extends WidgetView<SelectAreaPage, SelectAreaPageController> {
  const SelectAreaPageView(SelectAreaPageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: _AndroidAppBar(
        selectAreaController: state.selectAreaController,
        onQueryChanged: state.onQueryChanged,
      ),
      cupertinoNavBar: _IOSNavigationBar(
        selectAreaController: state.selectAreaController,
        onQueryChanged: state.onQueryChanged,
      ),
      body: BlocConsumer<AreasBloc, AreasState>(
        listener: state.areasStateHandler,
        builder: (context, aState) {
          if (aState is AreasLoaded) {
            if (state.selectAreaController!.text.isEmpty) {
              return _AreaSearchWidget(
                locale: state.locale,
                selectAreaController: state.selectAreaController,
                areas: state.areas!,
              );
            } else {
              return _AreaSearchWidget(
                locale: state.locale,
                selectAreaController: state.selectAreaController,
                areas: state.areasSearch,
              );
            }
          } else if (aState is AreasLoading) {
            return const CustomLoadingWidget(pop: true);
          } else if (aState is AreasError) {
            return HttpErrorWidget(
              failure: aState.failure,
              onRetry: () {
                state.areasBloc.add(const GetAreasEvent());
              },
            );
          } else {
            return const Offstage();
          }
        },
      ),
    );
  }
}

class _AreaSearchWidget extends StatelessWidget {
  const _AreaSearchWidget({
    Key? key,
    required this.locale,
    required this.selectAreaController,
    required this.areas,
  }) : super(key: key);

  final AppLocalizations? locale;
  final TextEditingController? selectAreaController;
  final List<Area> areas;

  @override
  Widget build(BuildContext context) {
    return areas.isEmpty
        ? CustomErrorWidget(
            hasImage: false,
            title: locale!.noResultFound,
            message:
                '${locale!.noItemFoundFor}${'\n${selectAreaController!.text.trim()}'}',
          )
        : ListView.builder(
            padding: const EdgeInsetsDirectional.only(
              top: StyleConsts.margin,
              bottom: StyleConsts.mediumMargin,
            ),
            itemCount: areas.length,
            itemBuilder: (context, index) => CarBrandItem(
              title: areas[index].content,
              onTap: () {
                Navigator.of(context).pop(areas[index]);
              },
            ),
          );
  }
}

class _AndroidAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _AndroidAppBar({
    Key? key,
    required this.selectAreaController,
    required this.onQueryChanged,
  }) : super(key: key);

  final TextEditingController? selectAreaController;
  final Function(String) onQueryChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: kToolbarHeight,
      child: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: CustomDivider(),
        ),
        leading: CustomBackButton(context),
        title: _AreaSearchField(
          selectAreaController: selectAreaController,
          onQueryChanged: onQueryChanged,
        ),
        titleSpacing: 0.0,
      ),
    );
  }

  @override
  Size get preferredSize => AppBar().preferredSize;
}

class _IOSNavigationBar extends StatelessWidget
    implements ObstructingPreferredSizeWidget {
  const _IOSNavigationBar({
    Key? key,
    required this.selectAreaController,
    required this.onQueryChanged,
  }) : super(key: key);

  final TextEditingController? selectAreaController;
  final Function(String) onQueryChanged;

  @override
  Widget build(BuildContext context) {
    return CupertinoNavigationBar(
      automaticallyImplyLeading: false,
      automaticallyImplyMiddle: false,
      backgroundColor: Colors.white,
      border: const Border(
        bottom: BorderSide(
          width: 1,
          color: AppColors.dividerColor,
        ),
      ),
      padding: EdgeInsetsDirectional.zero,
      leading: CustomBackButton(context),
      middle: _AreaSearchField(
        selectAreaController: selectAreaController,
        onQueryChanged: onQueryChanged,
      ),
    );
  }

  @override
  Size get preferredSize =>
      const Size.fromHeight(kMinInteractiveDimensionCupertino);

  @override
  bool shouldFullyObstruct(BuildContext context) {
    final Color backgroundColor =
        CupertinoDynamicColor.maybeResolve(Colors.white, context) ??
            CupertinoTheme.of(context).barBackgroundColor;
    return backgroundColor.alpha == 0xFF;
  }
}

class _AreaSearchField extends StatelessWidget {
  const _AreaSearchField({
    Key? key,
    required this.selectAreaController,
    required this.onQueryChanged,
  }) : super(key: key);

  final TextEditingController? selectAreaController;
  final Function(String) onQueryChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsetsDirectional.only(end: kIsIOS ? 0 : StyleConsts.padding),
      height: kIsIOS ? 36 : 42,
      child: TextField(
        controller: selectAreaController,
        keyboardType: TextInputType.text,
        onChanged: onQueryChanged,
        decoration: TextFieldDecoration.inputDecorationIcon(
          context,
          AppLocalizations.of(context)!.selectArea,
          null,
          const CustomIcon(
            icon: AppIcons.search,
            color: AppColors.textSubtitleColor,
            size: StyleConsts.smallIconSize,
          ),
        ),
      ),
    );
  }
}
