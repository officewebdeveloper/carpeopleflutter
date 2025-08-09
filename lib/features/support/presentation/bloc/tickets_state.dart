part of 'tickets_bloc.dart';

abstract class TicketsState extends Equatable {
  const TicketsState();

  @override
  List<Object> get props => [];
}

class TicketsInitial extends TicketsState {}

class TicketsLoading extends TicketsState {}

class TicketsNextLoading extends TicketsState {}

class TicketsLoaded extends TicketsState {
  final List<Ticket> tickets;

  const TicketsLoaded({required this.tickets});

  @override
  List<Object> get props => [tickets];
}

class TicketsError extends TicketsState {
  final Failure failure;

  const TicketsError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
