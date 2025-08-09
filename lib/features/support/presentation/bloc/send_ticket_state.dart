part of 'send_ticket_bloc.dart';

abstract class SendTicketState extends Equatable {
  const SendTicketState();

  @override
  List<Object> get props => [];
}

class SendTicketInitial extends SendTicketState {}

class SendTicketLoading extends SendTicketState {}

class SendTicketLoaded extends SendTicketState {
  final Ticket ticket;

  const SendTicketLoaded({required this.ticket});

  @override
  List<Object> get props => [ticket];
}

class SendTicketError extends SendTicketState {
  final Failure failure;

  const SendTicketError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}

class AnswerTicketLoaded extends SendTicketState {
  final TicketMessage ticketMessage;

  const AnswerTicketLoaded({required this.ticketMessage});

  @override
  List<Object> get props => [ticketMessage];
}

class AnswerTicketError extends SendTicketState {
  final String errorMessage;

  const AnswerTicketError({
    required this.errorMessage,
  });

  @override
  List<Object> get props => [errorMessage];
}
