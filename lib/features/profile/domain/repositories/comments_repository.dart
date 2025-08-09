import 'package:dartz/dartz.dart';

import '../../../../core/enums/comment_type.dart';
import '../../../../core/error/failures.dart';
import '../entities/comment.dart';

abstract class CommentsRepository {
  Future<Either<Failure, List<Comment>>> getComments(
    String? userId,
    CommentType commentType,
  );

  Future<Either<Failure, List<Comment>>> getCommentsPaginated(
    String userId,
    String? lastItemTime,
    int limit,
  );
}
