import 'package:equatable/equatable.dart';

import 'admin.dart';
import 'ticket.dart';

class TicketMessage extends Equatable {
  const TicketMessage({
    required this.id,
    required this.created,
    required this.updated,
    required this.parentTicket,
    required this.message,
    required this.status,
    required this.statusTitle,
    required this.admin,
    required this.files,
  });

  final String? id;
  final DateTime? created;
  final DateTime? updated;
  final Ticket? parentTicket;
  final String? message;
  final num? status;
  final String? statusTitle;
  final Admin? admin;
  final List<String>? files;

  TicketMessage copyWith({
    String? id,
    DateTime? created,
    DateTime? updated,
    Ticket? parentTicket,
    String? message,
    num? status,
    String? statusTitle,
    Admin? admin,
    List<String>? files,
  }) =>
      TicketMessage(
        id: id ?? this.id,
        created: created ?? this.created,
        updated: updated ?? this.updated,
        parentTicket: parentTicket ?? this.parentTicket,
        message: message ?? this.message,
        status: status ?? this.status,
        statusTitle: statusTitle ?? this.statusTitle,
        admin: admin ?? this.admin,
        files: files ?? this.files,
      );

  @override
  List<Object?> get props => [
        id,
        created,
        updated,
        parentTicket,
        message,
        status,
        statusTitle,
        admin,
        files,
      ];
}
