import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/faq.dart';
import '../models/faq_model.dart';

abstract class FaqsRemoteDatasource {
  /// Calls the baseUrl/faqs/paginated endpoint.
  ///
  /// Returns a list of [Faq] object on success
  /// Throws a [ServerException] for all error codes.
  Future<List<Faq>> getFaqsPaginated(int lastArrangeId, int limit);
}

@LazySingleton(as: FaqsRemoteDatasource)
class FaqsRemoteDatasourceImpl implements FaqsRemoteDatasource {
  FaqsRemoteDatasourceImpl();

  @override
  Future<List<Faq>> getFaqsPaginated(int lastArrangeId, int limit) async =>
      await http.getRequest<List<FaqModel>>(
        url: AppUrls.faqsPaginatedUrl(lastArrangeId, limit),
        headers: await http.getHeaders(),
        onResult: (response) {
          final List<FaqModel> carBrandModel = faqModelFromJson(
            utf8.decode(response.bodyBytes),
          );
          return carBrandModel;
        },
      );
}
