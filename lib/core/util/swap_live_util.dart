// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../features/nav_manager/presentation/widgets/swap_live_info_bottom_sheet.dart';
import '../../features/profile/domain/entities/comment.dart';
import '../../features/profile/domain/usescases/get_comments_by_id.dart';
import '../../features/profile/domain/usescases/get_swap_history_by_id.dart';
import '../../features/swap/domain/entities/swap_request.dart';
import '../../features/swap/domain/usescases/get_swap_live_by_id.dart';
import '../../features/swap_detail/domain/util/swap_util.dart';
import '../../features/swap_detail/presentation/widgets/rating_bottom_sheet.dart';
import '../../injectable.dart';
import '../app_constants/app_consts.dart';
import '../enums/comment_type.dart';
import '../enums/swap_status.dart';
import 'get_storage_controller.dart';
import 'time_util.dart';

class SwapLiveUtil {
  static Future<void> showSwapInfoBottomSheet(BuildContext context) async {
    GetSwapLiveById? getSwapLiveById = getIt.get<GetSwapLiveById>();
    final failureOrList = await getSwapLiveById.getSwapLive(
      controller.getUserId,
      "DESC",
      AppConsts.apiItemLimit,
      null,
    );

    List<SwapRequest>? swapLive;

    failureOrList.fold((failure) {}, (result) => swapLive = result);

    if (swapLive != null && swapLive!.isNotEmpty) {
      bool isSwapAvailable =
          swapLive!.first.swapStatus.index >= SwapStatus.waitingForSwap.index &&
              swapLive!.first.swapStatus.index <= SwapStatus.swapping.index;

      bool swapDateIsNotOver =
          swapLive!.first.swapStatus.index < SwapStatus.waitingForSwap.index &&
              !SwapUtil.isSwapEnded(swapLive!.first) &&
              TimeUtil.fullDateHours(
                      DateTime.now().subtract(const Duration(days: 1)))
                  .isBefore(swapLive!.first.fromToDates!.first.from!);

      bool iHaveToSetDone = (SwapUtil.isMe(swapLive!.first) &&
              swapLive!.first.swapStatus == SwapStatus.receiverTookCarBack) ||
          (!SwapUtil.isMe(swapLive!.first) &&
              swapLive!.first.swapStatus == SwapStatus.senderTookCarBack);
      if (isSwapAvailable || iHaveToSetDone || swapDateIsNotOver) {
        showMaterialModalBottomSheet(
          context: context,
          backgroundColor: Colors.transparent,
          builder: (_) => SwapLiveInfoBottomSheet(
            swap: swapLive!.first,
            onCloseTap: () {
              Navigator.pop(context);
            },
          ),
        );
      }
    }
  }

  static Future<void> showForceRateBottomSheet(BuildContext context) async {
    final GetSwapHistoryById getSwapHistoryById =
        getIt.get<GetSwapHistoryById>();

    final historyOrFailure = await getSwapHistoryById.getSwapHistory(
      controller.getUserId,
      "DESC",
      AppConsts.apiItemLimit,
      null,
      true,
    );

    List<SwapRequest>? swapHistories;

    historyOrFailure.fold((failure) {}, (result) => swapHistories = result);

    if (swapHistories != null && swapHistories!.isNotEmpty) {
      for (SwapRequest swapHistory in swapHistories!) {
        showMaterialModalBottomSheet(
          context: context,
          backgroundColor: Colors.transparent,
          isDismissible: false,
          builder: (_) => RatingBottomSheet(
            request: swapHistory,
            isMe: SwapUtil.isMe(swapHistory),
          ),
        );
      }
    }
  }

  static Future<void> getSwapRateBottomSheet(BuildContext context,
      {SwapRequest? swap}) async {
    final GetCommentsById getCommentsById = getIt.get<GetCommentsById>();
    final commentsOrFailure = await getCommentsById.getComments(
      controller.getUserId,
      CommentType.sent,
    );

    List<Comment>? comments;

    commentsOrFailure.fold((failure) {}, (result) => comments = result);

    if (swap != null) {
      bool showRateBottomSheet = comments != null &&
          comments!.isNotEmpty &&
          !SwapUtil.isRated(swap.id!, comments!);
      if (showRateBottomSheet) {
        showMaterialModalBottomSheet(
          context: context,
          backgroundColor: Colors.transparent,
          builder: (_) => RatingBottomSheet(
            request: swap,
            isMe: SwapUtil.isMe(swap),
          ),
        );
      }
    } else {
      final GetSwapHistoryById getSwapHistoryById =
          getIt.get<GetSwapHistoryById>();

      final historyOrFailure = await getSwapHistoryById.getSwapHistory(
        controller.getUserId,
        "DESC",
        AppConsts.apiItemLimit,
        null,
        null,
      );

      List<SwapRequest>? swapHistory;

      historyOrFailure.fold((failure) {}, (result) => swapHistory = result);

      if (swapHistory != null && swapHistory!.isNotEmpty) {
        if (!SwapUtil.isRated(swapHistory!.first.id!, comments!)) {
          showMaterialModalBottomSheet(
            context: context,
            backgroundColor: Colors.transparent,
            builder: (_) => RatingBottomSheet(
              request: swapHistory!.first,
              isMe: SwapUtil.isMe(swapHistory!.first),
            ),
          );
        }
      }
    }
  }
}
