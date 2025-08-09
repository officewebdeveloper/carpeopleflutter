import 'dart:convert';

import '../../../../core/util/time_util.dart';
import '../../domain/entities/ticket_message.dart';
import 'admin_model.dart';
import 'ticket_model.dart';

List<TicketMessageModel> ticketMessageModelListFromJson(String str) =>
    List<TicketMessageModel>.from(
        json.decode(str).map((x) => TicketMessageModel.fromJson(x)));

class TicketMessageModel extends TicketMessage {
  const TicketMessageModel({
    String? id,
    DateTime? created,
    DateTime? updated,
    TicketModel? parentTicket,
    String? message,
    num? status,
    String? statusTitle,
    AdminModel? admin,
    List<String>? files,
  }) : super(
          admin: admin,
          created: created,
          files: files,
          id: id,
          message: message,
          parentTicket: parentTicket,
          status: status,
          statusTitle: statusTitle,
          updated: updated,
        );

  factory TicketMessageModel.fromRawJson(String str) =>
      TicketMessageModel.fromJson(json.decode(str));

  factory TicketMessageModel.fromJson(Map<String, dynamic> json) =>
      TicketMessageModel(
        id: json["id"],
        created:
            TimeUtil.parse(json["created"] ?? DateTime.now().toIso8601String())
                .toLocal(),
        updated: TimeUtil.parse(json["updated"]).toLocal(),
        parentTicket: json["parentTicket"] != null
            ? TicketModel.fromJson(json["parentTicket"])
            : null,
        message: json["message"],
        status: json["status"],
        statusTitle: json["statusTitle"],
        admin:
            json["admin"] != null ? AdminModel.fromJson(json["admin"]) : null,
        files: List<String>.from(json["files"].map((x) => x)),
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
