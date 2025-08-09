import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart';
import 'package:http/io_client.dart' as http;

import 'package:dartz/dartz.dart';

import '../app_constants/app_consts.dart';
import '../error/exceptions.dart';
import '../error/failures.dart';
import '../models/api_error.dart';
import 'app_util.dart';
import 'firebase_util.dart';

Future<Map<String, String>?> getHeaders({
  bool putJsonHeader = false,
  bool putTextHeader = false,
}) async {
  Map<String, String> headers = {};
  final token = await FirebaseUtil.getIdToken();
  if (token != null && token.isNotEmpty) {
    headers.putIfAbsent("Authorization", () => "Bearer $token");
    if (putJsonHeader) {
      headers.putIfAbsent("Content-Type", () => "application/json");
    }

    if (putTextHeader) {
      headers.putIfAbsent("Content-Type", () => "text/plain");
    }

    return headers;
  } else {
    throw AuthException("HEADER RETRIEVAL ERROR");
  }
}

HResult handleHttpResponse<HResult extends Object?>({
  required Response response,
  required HResult Function() onResult,
  HResult Function()? onNoContentSuccess,
  HResult Function()? onNotFound,
  HResult Function()? onNotAcceptable,
}) {
  if (onNoContentSuccess != null && response.statusCode == 204) {
    return onNoContentSuccess();
  }

  if (onNotFound != null && response.statusCode == 404) {
    return onNotFound();
  }

  if (onNotAcceptable != null && response.statusCode == 406) {
    return onNotAcceptable();
  }

  if (response.statusCode == 200) {
    log("route: ${response.request?.url}, body: ${response.body}");
    return onResult();
  } else if (response.statusCode == 401) {
    throw AuthException(handleHttpError(response));
  } else {
    throw ServerException(
      handleHttpError(response),
      response.request?.url.toString() ?? "",
    );
  }
}

Future<HResult> getRequest<HResult extends Object?>({
  required String url,
  required Map<String, String>? headers,
  required HResult Function(Response) onResult,
  HResult Function()? onNoContentSuccess,
  HResult Function()? onNotFound,
  HResult Function()? onNotAcceptable,
}) async {
  final response = await _get(Uri.parse(url), headers: headers);

  return handleHttpResponse<HResult>(
    response: response,
    onResult: () => onResult(response),
    onNoContentSuccess: onNoContentSuccess,
    onNotFound: onNotFound,
    onNotAcceptable: onNotAcceptable,
  );
}

Future<HResult> postRequest<HResult extends Object?>({
  required String url,
  required Map<String, String>? headers,
  Object? body,
  required HResult Function(Response) onResult,
  HResult Function()? onNoContentSuccess,
  HResult Function()? onNotFound,
  HResult Function()? onNotAcceptable,
  Encoding? encoding,
}) async {
  var request = {
    "url": url,
    "body": body,
  };
  log(request.toString());
  final response = await _post(
    Uri.parse(url),
    headers: headers,
    body: body,
    encoding: encoding,
  );

  return handleHttpResponse<HResult>(
    response: response,
    onResult: () => onResult(response),
    onNoContentSuccess: onNoContentSuccess,
    onNotFound: onNotFound,
    onNotAcceptable: onNotAcceptable,
  );
}

Future<HResult> putRequest<HResult extends Object?>({
  required String url,
  required Map<String, String>? headers,
  Object? body,
  required HResult Function(Response) onResult,
  HResult Function()? onNoContentSuccess,
  HResult Function()? onNotFound,
  HResult Function()? onNotAcceptable,
  Encoding? encoding,
}) async {
  final response = await _put(
    Uri.parse(url),
    headers: headers,
    body: body,
    encoding: encoding,
  );

  return handleHttpResponse<HResult>(
    response: response,
    onResult: () => onResult(response),
    onNoContentSuccess: onNoContentSuccess,
    onNotFound: onNotFound,
    onNotAcceptable: onNotAcceptable,
  );
}

Future<HResult> deleteRequest<HResult extends Object?>({
  required String url,
  required Map<String, String>? headers,
  Object? body,
  required HResult Function(Response) onResult,
  HResult Function()? onNoContentSuccess,
  HResult Function()? onNotFound,
  HResult Function()? onNotAcceptable,
  Encoding? encoding,
}) async {
  final response = await _delete(
    Uri.parse(url),
    headers: headers,
    body: body,
    encoding: encoding,
  );

  return handleHttpResponse<HResult>(
    response: response,
    onResult: () => onResult(response),
    onNoContentSuccess: onNoContentSuccess,
    onNotFound: onNotFound,
    onNotAcceptable: onNotAcceptable,
  );
}

Future<HResult> patchRequest<HResult extends Object?>({
  required String url,
  required Map<String, String>? headers,
  Object? body,
  required HResult Function(Response) onResult,
  HResult Function()? onNoContentSuccess,
  HResult Function()? onNotFound,
  HResult Function()? onNotAcceptable,
  Encoding? encoding,
}) async {
  final response = await _patch(
    Uri.parse(url),
    headers: headers,
    body: body,
    encoding: encoding,
  );

  return handleHttpResponse<HResult>(
    response: response,
    onResult: () => onResult(response),
    onNoContentSuccess: onNoContentSuccess,
    onNotFound: onNotFound,
    onNotAcceptable: onNotAcceptable,
  );
}

Future<Either<Failure, PResult>> repositoryHandler<PResult extends Object?>({
  required Future<PResult> Function() result,
}) async {
  final List<ConnectivityResult> connectivityResult =
      await (Connectivity().checkConnectivity());

  if (!connectivityResult.contains(ConnectivityResult.none)) {
    try {
      return Right(await result());
    } on ServerException catch (e) {
      log(e.toString());
      AppUtil.captureException(e);
      return Left(ServerFailure(e.message));
    } on AuthException catch (e) {
      log(e.toString());
      AppUtil.captureException(e);
      return Left(AuthFailure());
    } on SocketException catch (e) {
      log(e.message);
      return e.message.contains("timed out")
          ? Left(TimeoutFailure())
          : Left(ServerFailure(e.message));
    } catch (e, s) {
      log(e.toString());
      AppUtil.captureException(e, stackTrace: s);
      return Left(ServerFailure(e.toString()));
    }
  } else {
    return const Left(NetworkFailure());
  }
}

String handleHttpError(Response response) {
  String error = utf8.decode(response.bodyBytes);
  try {
    if (error.contains('message') && !error.contains("messages")) {
      return ApiError.fromJson(json.decode(error)).message;
    } else {
      return '${response.statusCode}: $error';
    }
  } catch (e, s) {
    AppUtil.captureException(e, stackTrace: s);
    return "${response.statusCode}: $error";
  }
}

Future<Response> _get(Uri url, {Map<String, String>? headers}) =>
    _withClient((client) => client.get(url, headers: headers));

Future<Response> _post(Uri url,
        {Map<String, String>? headers, Object? body, Encoding? encoding}) =>
    _withClient((client) =>
        client.post(url, headers: headers, body: body, encoding: encoding));

Future<Response> _delete(Uri url,
        {Map<String, String>? headers, Object? body, Encoding? encoding}) =>
    _withClient((client) =>
        client.delete(url, headers: headers, body: body, encoding: encoding));

Future<Response> _put(Uri url,
        {Map<String, String>? headers, Object? body, Encoding? encoding}) =>
    _withClient((client) =>
        client.put(url, headers: headers, body: body, encoding: encoding));

Future<Response> _patch(Uri url,
        {Map<String, String>? headers, Object? body, Encoding? encoding}) =>
    _withClient((client) =>
        client.patch(url, headers: headers, body: body, encoding: encoding));

Future<T> _withClient<T>(Future<T> Function(Client) fn) async {
  var client =
      http.IOClient(HttpClient()..connectionTimeout = AppConsts.httpTimeout);
  try {
    return await fn(client);
  } finally {
    client.close();
  }
}
