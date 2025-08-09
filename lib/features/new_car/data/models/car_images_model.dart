import 'package:equatable/equatable.dart';

class CarImagesModel extends Equatable {
  final String mainImage;
  final String frontSide;
  final String backSide;
  final String rightSide;
  final String leftSide;
  final String frontSeat;
  final String backSeat;
  final String wheels;
  final String video;

  const CarImagesModel({
    required this.mainImage,
    required this.frontSide,
    required this.backSide,
    required this.rightSide,
    required this.leftSide,
    required this.frontSeat,
    required this.backSeat,
    required this.wheels,
    required this.video,
  });

  @override
  List<Object> get props => [
        mainImage,
        frontSide,
        backSide,
        rightSide,
        leftSide,
        frontSeat,
        backSeat,
        wheels,
        video,
      ];
}
