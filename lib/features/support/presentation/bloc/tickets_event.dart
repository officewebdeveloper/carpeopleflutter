part of 'tickets_bloc.dart';

abstract class TicketsEvent extends Equatable {
  const TicketsEvent();

  @override
  List<Object> get props => [];
}

class GetTicketsEvent extends TicketsEvent {
  final String userId;
  const GetTicketsEvent(
    this.userId,
  );

  @override
  List<Object> get props => [
        userId,
      ];
}

class GetNextTicketsEvent extends TicketsEvent {
  final String userId;
  const GetNextTicketsEvent(
    this.userId,
  );

  @override
  List<Object> get props => [
        userId,
      ];
}
