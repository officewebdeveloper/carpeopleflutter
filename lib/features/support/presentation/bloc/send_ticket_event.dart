part of 'send_ticket_bloc.dart';

abstract class SendTicketEvent extends Equatable {
  const SendTicketEvent();

  @override
  List<Object?> get props => [];
}

class PostSendTicketEvent extends SendTicketEvent {
  final String userId;
  final String email;
  final String subject;
  final String message;

  const PostSendTicketEvent(
    this.userId,
    this.email,
    this.subject,
    this.message,
  );

  @override
  List<Object> get props => [
        userId,
        email,
        subject,
        message,
      ];
}

class PostAnswerTicketEvent extends SendTicketEvent {
  final BuildContext context;
  final String? parentTicketId;
  final String message;

  const PostAnswerTicketEvent(
    this.context,
    this.parentTicketId,
    this.message,
  );

  @override
  List<Object?> get props => [
        context,
        parentTicketId,
        message,
      ];
}
