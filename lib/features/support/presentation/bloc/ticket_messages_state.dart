part of 'ticket_messages_bloc.dart';

abstract class TicketMessagesState extends Equatable {
  const TicketMessagesState();

  @override
  List<Object> get props => [];
}

class TicketMessagesInitial extends TicketMessagesState {}

class TicketMessagesLoading extends TicketMessagesState {}

class TicketNextMessagesLoading extends TicketMessagesState {}

class TicketMessagesLoaded extends TicketMessagesState {
  final List<TicketMessage> ticketMessages;

  const TicketMessagesLoaded({required this.ticketMessages});

  @override
  List<Object> get props => [ticketMessages];
}

class TicketMessagesError extends TicketMessagesState {
  final Failure failure;

  const TicketMessagesError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
