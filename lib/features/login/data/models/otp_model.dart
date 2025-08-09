import 'package:equatable/equatable.dart';

class OtpModel extends Equatable {
  final String? phoneNumber;
  final String? verificationId;

  const OtpModel({
    required this.phoneNumber,
    required this.verificationId,
  });

  @override
  List<Object?> get props => [
        phoneNumber,
        verificationId,
      ];
}
