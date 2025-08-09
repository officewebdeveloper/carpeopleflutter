import 'dart:convert';

import '../../../../core/util/time_util.dart';
import '../../../profile/data/models/user_model.dart';
import '../../domain/entities/ticket.dart';

List<TicketModel> ticketModelListFromJson(String str) => List<TicketModel>.from(
    json.decode(str).map((x) => TicketModel.fromJson(x)));

class TicketModel extends Ticket {
  const TicketModel({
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
    UserModel? user,
  }) : super(
          created: created,
          files: files,
          haveNewTicket: haveNewTicket,
          id: id,
          message: message,
          status: status,
          statusTitle: statusTitle,
          subject: subject,
          ticketId: ticketId,
          updated: updated,
          user: user,
        );

  factory TicketModel.fromRawJson(String str) =>
      TicketModel.fromJson(json.decode(str));

  factory TicketModel.fromJson(Map<String, dynamic> json) => TicketModel(
        created:
            TimeUtil.parse(json["created"] ?? DateTime.now().toIso8601String()),
        files: const [],
        haveNewTicket: json["haveNewTicket"],
        id: json["id"],
        message: json["message"],
        status: json["status"],
        statusTitle: json["statusTitle"],
        subject: json["subject"],
        ticketId: json["ticketId"],
        updated:
            TimeUtil.parse(json["updated"] ?? DateTime.now().toIso8601String()),
        user: json["user"] != null ? UserModel.fromJson(json["user"]) : null,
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
