
import '../../../swap/domain/entities/swap_request.dart';
import 'user.dart';

class Comment {
  Comment({
    required this.comment,
    required this.created,
    required this.id,
    required this.receiverUser,
    required this.score,
    required this.senderUser,
    required this.updated,
    required this.swap,
  });

  final String? comment;
  final DateTime? created;
  final String? id;
  final User? receiverUser;
  final int? score;
  final User? senderUser;
  final DateTime? updated;
  final SwapRequest? swap;
}
