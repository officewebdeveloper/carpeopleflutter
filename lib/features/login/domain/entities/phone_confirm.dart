import 'package:equatable/equatable.dart';

import '../../../profile/domain/entities/user.dart';

class PhoneConfirm extends Equatable {
  const PhoneConfirm({
    required this.id,
    required this.signedUp,
    required this.user,
  });

  final String? id;
  final bool? signedUp;
  final User? user;

  @override
  List<Object?> get props => [id, signedUp, user];
}
