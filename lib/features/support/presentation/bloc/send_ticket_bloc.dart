import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/app_util.dart';
import '../../domain/entities/ticket.dart';
import '../../domain/entities/ticket_message.dart';
import '../../domain/usescases/post_answer_ticket_by_parent_ticket_id.dart';
import '../../domain/usescases/post_send_ticket.dart';

part 'send_ticket_event.dart';
part 'send_ticket_state.dart';

@injectable
class SendTicketBloc extends Bloc<SendTicketEvent, SendTicketState> {
  SendTicketBloc(
    this.postSendTicket,
    this.postAnswerTicketByParentTicketId,
  ) : super(SendTicketInitial()) {
    on<PostSendTicketEvent>(
      (event, emit) async {
        emit(SendTicketLoading());
        final failureOrList = await postSendTicket!.getData(
          event.userId,
          event.email,
          event.subject,
          event.message,
        );
        emit(
          failureOrList.fold(
            (failure) => SendTicketError(failure: failure),
            (ticketResult) => SendTicketLoaded(ticket: ticketResult),
          ),
        );
      },
    );

    on<PostAnswerTicketEvent>(
      (event, emit) async {
        emit(SendTicketLoading());
        final failureOrList =
            await postAnswerTicketByParentTicketId!.answerTicket(
          event.parentTicketId,
          event.message,
        );
        emit(
          failureOrList.fold(
            (failure) => AnswerTicketError(
                errorMessage:
                    AppUtil.mapFailureToMessage(event.context, failure)),
            (ticketMessageResult) =>
                AnswerTicketLoaded(ticketMessage: ticketMessageResult),
          ),
        );
      },
    );
  }

  final PostSendTicket? postSendTicket;
  final PostAnswerTicketByParentTicketId? postAnswerTicketByParentTicketId;
}
