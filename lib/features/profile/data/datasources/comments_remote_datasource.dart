import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/enums/comment_type.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/comment.dart';
import '../models/comment_model.dart';

abstract class CommentsRemoteDatasource {
  Future<List<Comment>> getComments(
    String? userId,
    CommentType commentType,
  );

  Future<List<Comment>> getCommensPaginated(
    String userId,
    String? lastItemTime,
    int limit,
  );
}

@LazySingleton(as: CommentsRemoteDatasource)
class CommentsRemoteDatasourceImpl implements CommentsRemoteDatasource {
  @override
  Future<List<Comment>> getComments(
    String? userId,
    CommentType commentType,
  ) async =>
      await http.getRequest<List<Comment>>(
        url: commentType == CommentType.received
            ? AppUrls.getCommentsUrl(userId!)
            : AppUrls.getSentCommentsUrl(userId!),
        headers: await http.getHeaders(),
        onResult: (response) => commentModelListFromJson(
          utf8.decode(response.bodyBytes),
        ),
      );

  @override
  Future<List<Comment>> getCommensPaginated(
    String userId,
    String? lastItemTime,
    int limit,
  ) async =>
      await http.getRequest<List<Comment>>(
        url: AppUrls.getReceivedCommentsPaginatedUrl(
          userId,
          lastItemTime,
          limit,
        ),
        headers: await http.getHeaders(),
        onResult: (response) => commentModelListFromJson(
          utf8.decode(response.bodyBytes),
        ),
      );
}
