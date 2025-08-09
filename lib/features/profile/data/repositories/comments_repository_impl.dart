import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/enums/comment_type.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/comment.dart';
import '../../domain/repositories/comments_repository.dart';
import '../datasources/comments_remote_datasource.dart';

@LazySingleton(as: CommentsRepository)
class CommentsRepositoryImpl implements CommentsRepository {
  final CommentsRemoteDatasource? datasource;

  CommentsRepositoryImpl({
    required this.datasource,
  });
  @override
  Future<Either<Failure, List<Comment>>> getComments(
    String? userId,
    CommentType commentType,
  ) async =>
      await http.repositoryHandler<List<Comment>>(
        result: () async => await datasource!.getComments(
          userId,
          commentType,
        ),
      );

  @override
  Future<Either<Failure, List<Comment>>> getCommentsPaginated(
    String userId,
    String? lastItemTime,
    int limit,
  ) async =>
      await http.repositoryHandler<List<Comment>>(
        result: () async => await datasource!.getCommensPaginated(
          userId,
          lastItemTime,
          limit,
        ),
      );
}
