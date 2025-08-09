import 'package:flutter/material.dart';

import '../../../../../core/enums/swap_change_sender.dart';
import '../../../../../core/util/get_storage_controller.dart';
import '../../../domain/entities/swap_request.dart';
import 'swap_change_location_request_card.dart';
import 'swap_extend_time_request_card.dart';
import 'swap_request_card.dart';
import 'swap_request_waiting_card.dart';

class SwapRequestWidget extends StatelessWidget {
  const SwapRequestWidget({
    Key? key,
    required GetStorageController? controller,
    required this.request,
  })  : _controller = controller,
        super(key: key);

  final GetStorageController? _controller;
  final SwapRequest request;

  @override
  Widget build(BuildContext context) {
    if ((request.swapExtendTime != null &&
            request.swapExtendTime!.isNotEmpty &&
            request.swapExtendTime!.last.status == 0) &&
        (request.swapLocationRes != null &&
            request.swapLocationRes!.isNotEmpty &&
            request.swapLocationRes!.last.status == 0)) {
      return Column(
        children: [
          SwapExtendTimeRequestCard(
            scSender:
                request.senderSwapAdReq!.user!.id == _controller!.getUserId
                    ? SwapChangeSender.me
                    : SwapChangeSender.other,
            request: request,
          ),
          SwapChangeLocationRequestCard(
            scSender:
                request.senderSwapAdReq!.user!.id == _controller!.getUserId
                    ? SwapChangeSender.me
                    : SwapChangeSender.other,
            request: request,
          )
        ],
      );
    } else {
      if (request.swapExtendTime != null &&
          request.swapExtendTime!.isNotEmpty &&
          request.swapExtendTime!.last.status == 0) {
        return SwapExtendTimeRequestCard(
          scSender: request.senderSwapAdReq!.user!.id == _controller!.getUserId
              ? SwapChangeSender.me
              : SwapChangeSender.other,
          request: request,
        );
      } else {
        if (request.swapLocationRes != null && request.swapLocationRes!.isNotEmpty &&
            request.swapLocationRes!.last.status == 0) {
          return SwapChangeLocationRequestCard(
            scSender:
                request.senderSwapAdReq!.user!.id == _controller!.getUserId
                    ? SwapChangeSender.me
                    : SwapChangeSender.other,
            request: request,
          );
        } else {
          if (request.senderSwapAdReq!.user!.id == _controller!.getUserId) {
            return SwapRequestWaitingCard(
              request: request,
            );
          } else {
            return SwapRequestCard(
              request: request,
            );
          }
        }
      }
    }
  }
}
