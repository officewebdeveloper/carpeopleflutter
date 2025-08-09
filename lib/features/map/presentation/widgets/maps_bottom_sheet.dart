import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:map_launcher/map_launcher.dart';

import '../../../../core/styles/text_styles.dart';

class MapsBottomSheet extends StatelessWidget {
  const MapsBottomSheet({
    Key? key,
    required this.availableMaps,
    required this.coordinates,
  }) : super(key: key);

  final List<AvailableMap> availableMaps;
  final Coords coordinates;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            for (AvailableMap map in availableMaps)
              ListTile(
                onTap: () => map.showDirections(
                  destination: coordinates,
                ),
                title: Text(map.mapName, style: TextStyles.textMedium),
                leading: SvgPicture.asset(
                  map.icon,
                  height: 30.0,
                  width: 30.0,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
