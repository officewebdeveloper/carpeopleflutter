import 'package:equatable/equatable.dart';

import '../../../profile/domain/entities/user.dart';

class Ticket extends Equatable {
  const Ticket({
    required this.created,
    required this.files,
    required this.haveNewTicket,
    required this.id,
    required this.message,
    required this.status,
    required this.statusTitle,
    required this.subject,
    required this.ticketId,
    required this.updated,
    required this.user,
  });

  final DateTime? created;
  final List<String>? files;
  final bool? haveNewTicket;
  final String? id;
  final String? message;
  final num? status;
  final String? statusTitle;
  final String? subject;
  final num? ticketId;
  final DateTime? updated;
  final User? user;

  Ticket copyWith({
    DateTime? created,
    List<String>? files,
    bool? haveNewTicket,
    String? id,
    String? message,
    num? status,
    String? statusTitle,
    String? subject,
    num? ticketId,
    DateTime? updated,
    User? user,
  }) =>
      Ticket(
        created: created ?? this.created,
        files: files ?? this.files,
        haveNewTicket: haveNewTicket ?? this.haveNewTicket,
        id: id ?? this.id,
        message: message ?? this.message,
        status: status ?? this.status,
        statusTitle: statusTitle ?? this.statusTitle,
        subject: subject ?? this.subject,
        ticketId: ticketId ?? this.ticketId,
        updated: updated ?? this.updated,
        user: user ?? this.user,
      );

  @override
  List<Object?> get props => [
        created,
        files,
        haveNewTicket,
        id,
        message,
        status,
        statusTitle,
        subject,
        ticketId,
        updated,
        user,
      ];
}
