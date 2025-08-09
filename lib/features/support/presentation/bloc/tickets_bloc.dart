import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/time_zone_util.dart';
import '../../domain/entities/ticket.dart';
import '../../domain/usescases/get_tickets_by_user_id.dart';

part 'tickets_event.dart';
part 'tickets_state.dart';

@injectable
class TicketsBloc extends Bloc<TicketsEvent, TicketsState> {
  final String _direction = "DESC";
  final List<Ticket> _tickets = [];
  String get _lastTicketTime =>
      _tickets.isNotEmpty ? toServerTime(_tickets.last.created?.toUtc()) : "";
  int _lastPageLength = 0;

  List<Ticket> get tickets => _tickets;
  bool get hasMore => _lastPageLength >= AppConsts.apiItemLimit;
  TicketsBloc(this.getTicketsByUserId) : super(TicketsInitial()) {
    on<GetTicketsEvent>(
      (event, emit) => _getTickets(event, emit),
    );

    on<GetNextTicketsEvent>(
      (event, emit) => _getNextTickets(event, emit),
      transformer: AppUtil.throttleDroppable(AppConsts.throttleDuration),
    );
  }

  final GetTicketsByUserId? getTicketsByUserId;

  _getTickets(GetTicketsEvent event, Emitter<TicketsState> emit) async {
    emit(TicketsLoading());
    final failureOrList = await getTicketsByUserId!.getTickets(
      event.userId,
      _direction,
      null,
      AppConsts.apiItemLimit,
    );
    _tickets.clear();
    _lastPageLength = 0;
    emit(
      failureOrList.fold(
        (failure) => TicketsError(failure: failure),
        (ticketsResult) {
          _tickets.addAll(ticketsResult);
          _lastPageLength = ticketsResult.length;
          return TicketsLoaded(tickets: ticketsResult);
        },
      ),
    );
  }

  _getNextTickets(GetNextTicketsEvent event, Emitter<TicketsState> emit) async {
    emit(TicketsNextLoading());
    final failureOrList = await getTicketsByUserId!.getTickets(
      event.userId,
      _direction,
      _lastTicketTime,
      AppConsts.apiItemLimit,
    );
    emit(
      failureOrList.fold(
        (failure) => TicketsError(failure: failure),
        (ticketsResult) {
          _tickets.addAll(ticketsResult);
          _lastPageLength = ticketsResult.length;
          return TicketsLoaded(tickets: ticketsResult);
        },
      ),
    );
  }
}
