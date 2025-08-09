import 'package:equatable/equatable.dart';

import '../../presentation/widgets/car_ad_tag_widget.dart';

class TagModel extends Equatable {
  final CarAdTagWidget tagTitle;
  final String infoTitle;
  final String? infoDetail;
  final bool showFooter;

  const TagModel({
    required this.tagTitle,
    required this.infoTitle,
    required this.infoDetail,
    this.showFooter = true,
  });

  @override
  List<Object?> get props => [
        tagTitle,
        infoTitle,
        infoDetail,
        showFooter,
      ];
}
