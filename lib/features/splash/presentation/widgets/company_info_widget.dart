import 'package:flutter/material.dart';

import '../../../../core/util/app_util.dart';

class CompanyInfo extends StatelessWidget {
  const CompanyInfo({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(22.0),
      child: Column(
        children: <Widget>[
          const Text(
            'Appfinder International FZ-LLC',
            style: TextStyle(
                fontSize: 14,
                fontFamily: 'IRANSans',
                fontWeight: FontWeight.w400,
                color: Colors.white),
          ),
          const SizedBox(height: 4),
          Text(
            "${DateTime.now().year.toString()}${AppUtil.getEnironmentName()}",
            style: const TextStyle(
              fontSize: 14,
              fontFamily: 'IRANSans',
              fontWeight: FontWeight.w400,
              color: Colors.white,
            ),
          )
        ],
      ),
    );
  }
}
