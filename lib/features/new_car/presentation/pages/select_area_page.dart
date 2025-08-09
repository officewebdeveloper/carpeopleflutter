import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/util/app_util.dart';
import '../../../car_detail/presentation/bloc/areas_bloc.dart';
import '../../domain/entities/area.dart';
import 'select_area_page.ui.dart';

class SelectAreaPage extends StatefulWidget {
  static const String routeName = '/selectArea';
  const SelectAreaPage({Key? key}) : super(key: key);

  @override
  State<SelectAreaPage> createState() => SelectAreaPageController();
}

class SelectAreaPageController extends State<SelectAreaPage> {
  AppLocalizations? locale;
  TextEditingController? selectAreaController;
  List<Area>? areas;
  late List<Area> areasSearch;
  late AreasBloc areasBloc;

  @override
  void initState() {
    super.initState();
    selectAreaController = TextEditingController();
    Future.delayed(
      Duration.zero,
      () {
        areasBloc = BlocProvider.of<AreasBloc>(context);
        areasBloc.add(const GetAreasEvent());
      },
    );
  }

  @override
  void dispose() {
    selectAreaController!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    locale = AppLocalizations.of(context);
    return SelectAreaPageView(this);
  }

  void onQueryChanged(value) {
    try {
      if (value.isNotEmpty) {
        final List<Area> foundList = [];
        for (var element in areas!) {
          if (element.content!
              .toLowerCase()
              .startsWith(value.toLowerCase().trim())) {
            foundList.add(element);
          }
        }

        setState(() {
          areasSearch = foundList;
        });
      } else {
        setState(() {
          areasSearch = areas!;
        });
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void areasStateHandler(BuildContext context, AreasState state) {
    if (state is AreasError) {
      AppUtil.showToast(AppUtil.mapFailureToMessage(context, state.failure));
      Navigator.of(context).pop();
    }

    if (state is AreasLoaded) {
      upateAreas(state.areas.content);
    }
  }

  void upateAreas(List<Area>? content) {
    areas = content;
  }
}
