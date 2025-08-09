import 'package:flutter/cupertino.dart' as cupertino;
import 'package:flutter/material.dart';

import '../app_constants/app_consts.dart';

class RefreshableErrorWidget extends StatelessWidget {
  final Widget errorWidget;
  final RefreshCallback onRefresh;
  const RefreshableErrorWidget({
    Key? key,
    required this.errorWidget,
    required this.onRefresh,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return kIsIOS
        ? CustomScrollView(
            slivers: [
              cupertino.CupertinoSliverRefreshControl(
                onRefresh: onRefresh,
              ),
              SliverList(
                delegate: SliverChildListDelegate(
                  [
                    const cupertino.SizedBox(height: 50),
                    Center(
                      child: Container(
                        margin: const EdgeInsetsDirectional.only(top: 18),
                        alignment: Alignment.center,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            errorWidget,
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              )
            ],
          )
        : RefreshIndicator(
            onRefresh: onRefresh,
            child: cupertino.ScrollConfiguration(
              behavior: _MyBehavior(),
              child: ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.all(20.0),
                children: [
                  const SizedBox(height: 50),
                  Center(
                    child: Container(
                      alignment: Alignment.center,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          errorWidget,
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
  }
}

class _MyBehavior extends ScrollBehavior {
  @override
  Widget buildOverscrollIndicator(
      BuildContext context, Widget child, ScrollableDetails scrollableDetails) {
    return child;
  }
}
