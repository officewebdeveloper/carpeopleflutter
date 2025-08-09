import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/enums/comment_type.dart';
import '../../../../core/error/failures.dart';
import '../entities/comment.dart';
import '../repositories/comments_repository.dart';

@injectable
class GetCommentsById {
  final CommentsRepository? repository;

  GetCommentsById(this.repository);

  Future<Either<Failure, List<Comment>>> getComments(
    String? userId,
    CommentType commentType,
  ) async {
    return await repository!.getComments(
      userId,
      commentType,
    );
  }

  Future<Either<Failure, List<Comment>>> getCommentsPaginated(
    String userId,
    String? lastItemTime,
    int limit,
  ) async {
    return await repository!.getCommentsPaginated(userId, lastItemTime, limit);
  }
}
