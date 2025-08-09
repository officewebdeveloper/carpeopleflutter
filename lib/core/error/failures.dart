import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  const Failure();

  @override
  List<Object> get props => [];
}

class ServerFailure extends Failure {
  final String errorMessage;

  const ServerFailure(this.errorMessage);

  @override
  List<Object> get props => [errorMessage];
}

class NetworkFailure extends Failure {
  final String? errorMessage;

  const NetworkFailure({this.errorMessage});

  @override
  List<Object> get props => [errorMessage ?? ""];
}

class AuthFailure extends Failure {}

class TimeoutFailure extends Failure {}

class CacheFailure extends Failure {}
