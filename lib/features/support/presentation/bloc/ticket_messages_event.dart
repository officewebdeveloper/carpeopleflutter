part of 'ticket_messages_bloc.dart';

abstract class TicketMessagesEvent extends Equatable {
  const TicketMessagesEvent();

  @override
  List<Object?> get props => [];
}

class GetTicketMessagesEvent extends TicketMessagesEvent {
  final String? ticketId;
  const GetTicketMessagesEvent(
    this.ticketId,
  );

  @override
  List<Object?> get props => [
        ticketId,
      ];
}

class GetNextTicketMessagesEvent extends TicketMessagesEvent {
  final String? ticketId;
  const GetNextTicketMessagesEvent(
    this.ticketId,
  );

  @override
  List<Object?> get props => [
        ticketId,
      ];
}
