import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:shimmer/shimmer.dart';
import 'package:swappy/core/util/app_util.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/firebase_util.dart';
import '../../../../core/util/time_util.dart';
import '../../../../core/widgets/custom_image.dart';
import '../../data/models/chat_room_model.dart';
import '../../data/models/firebase_user.dart';
import '../../data/models/message_model.dart';

class ChatListItem extends StatefulWidget {
  const ChatListItem({
    Key? key,
    required ChatRoomModel chatItem,
    required Function(String name, String image, String userBackendId) onTap,
  })  : _chatItem = chatItem,
        _onTap = onTap,
        super(key: key);

  final ChatRoomModel _chatItem;
  final Function(String name, String image, String userBackendId) _onTap;

  @override
  State<ChatListItem> createState() => _ChatListItemState();
}

class _ChatListItemState extends State<ChatListItem> {
  Stream<QuerySnapshot<MessageModel>>? lastMessage;
  Stream<DocumentSnapshot<FirebaseUser>>? userInfo;
  String userId = "";

  @override
  void initState() {
    super.initState();
    userId = FirebaseUtil.getOtherUserId(widget._chatItem.usersId);
    if (userId.isNotEmpty) {
      userInfo = FirebaseFirestore.instance
          .collection(AppConsts.users)
          .doc(userId)
          .withConverter<FirebaseUser>(
              fromFirestore: (snapshot, options) =>
                  FirebaseUser.fromJson(snapshot.data()!),
              toFirestore: (user, options) => user.toJson())
          .get()
          .asStream();
      lastMessage = FirebaseFirestore.instance
          .collection(AppConsts.messages)
          .orderBy("CreatedAt", descending: true)
          .where(
            "AccessibleByUsers",
            arrayContains: FirebaseUtil.auth.currentUser!.uid,
          )
          .where("ChatRoomId", isEqualTo: widget._chatItem.chatRoomId)
          .limit(1)
          .withConverter<MessageModel>(
            fromFirestore: (snapshot, options) =>
                MessageModel.fromJson(snapshot.data()!),
            toFirestore: (message, options) => message.toJson(),
          )
          .snapshots();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (userId.isNotEmpty) {
      return StreamBuilder<DocumentSnapshot<FirebaseUser>>(
        stream: userInfo,
        builder: (context, userSnap) {
          return StreamBuilder<QuerySnapshot<MessageModel>>(
            stream: lastMessage,
            builder: (context, snapshot) {
              MessageModel? message;
              FirebaseUser? user;
              if (userSnap.data != null) {
                user = userSnap.data!.data();
              }
              if (snapshot.hasData && snapshot.data!.docs.isNotEmpty) {
                message = snapshot.data!.docs.first.data();
              }

              bool hasNewMessages = message != null
                  ? message.receiverId ==
                          FirebaseAuth.instance.currentUser!.uid &&
                      !message.isSeen!
                  : false;
              return Container(
                margin: const EdgeInsetsDirectional.only(
                  top: StyleConsts.margin,
                  start: StyleConsts.margin,
                  end: StyleConsts.margin,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
                  color: Colors.white,
                  border: Border.all(
                    color: AppColors.cardBorderColor,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.boxShadowColor,
                      offset: const Offset(0, 0),
                      blurRadius: 2,
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: userSnap.hasData && user != null
                        ? () => widget._onTap(
                              user!.userName ?? "",
                              user.userProfileImage ?? "",
                              user.userBackendId ?? "",
                            )
                        : null,
                    borderRadius:
                        BorderRadius.circular(StyleConsts.borderRadius),
                    child: Padding(
                      padding: const EdgeInsets.all(StyleConsts.mediumMargin),
                      child: Row(
                        children: [
                          if (userSnap.hasData)
                            ClipRRect(
                              child: SizedBox(
                                height: 62,
                                width: 62,
                                child: CircleAvatar(
                                  radius: 30,
                                  backgroundColor: Colors.blue[50],
                                  child: Center(
                                    child: user != null &&
                                            user.userProfileImage != null
                                        ? SizedBox(
                                            width: 62,
                                            height: 62,
                                            child: ClipOval(
                                              child: CustomImage(
                                                imageUrl:
                                                    AppUtil.resizeProfileImage(
                                                  62,
                                                  userSnap.data!
                                                          .data()!
                                                          .userProfileImage ??
                                                      "",
                                                ),
                                                width: 62,
                                                height: 62,
                                                placeHolder: Image.asset(
                                                  AppImages.placeHolder,
                                                  height: 62,
                                                  width: 62,
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                            ),
                                          )
                                        : Text(
                                            user != null
                                                ? user.userName!
                                                    .substring(0, 1)
                                                    .toUpperCase()
                                                : "",
                                            style: const TextStyle(
                                              color: AppColors.accentColor,
                                              fontSize: 18,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                  ),
                                ),
                              ),
                            ),
                          if (!userSnap.hasData)
                            const ClipOval(
                              child: _Shimmer(
                                width: 62,
                                height: 62,
                              ),
                            ),
                          Expanded(
                            child: SizedBox(
                              height: 46,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  const SizedBox(width: StyleConsts.padding),
                                  Expanded(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            if (userSnap.hasData)
                                              Text(
                                                user != null
                                                    ? user.userName ?? ""
                                                    : "",
                                                style:
                                                    TextStyles.textMediumBold,
                                              ),
                                            if (!userSnap.hasData)
                                              Expanded(
                                                child: Container(
                                                  margin:
                                                      const EdgeInsetsDirectional
                                                          .only(
                                                    top: 4,
                                                  ),
                                                  child: const _Shimmer(
                                                    width: null,
                                                    height: 15,
                                                  ),
                                                ),
                                              ),
                                            const SizedBox(width: 6),
                                            if (snapshot.hasData)
                                              if (hasNewMessages)
                                                Container(
                                                  width: 5,
                                                  height: 5,
                                                  decoration:
                                                      const BoxDecoration(
                                                    color:
                                                        AppColors.accentColor,
                                                    shape: BoxShape.circle,
                                                  ),
                                                )
                                          ],
                                        ),
                                        if (snapshot.hasData)
                                          Text(
                                            message != null
                                                ? message.message ?? ""
                                                : "",
                                            style:
                                                TextStyles.textSmall.copyWith(
                                              color:
                                                  AppColors.textSubtitleColor,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        if (!snapshot.hasData)
                                          const _MessageShimmer(),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsetsDirectional.only(
                                      top: 2,
                                    ),
                                    child: snapshot.hasData
                                        ? Text(
                                            message != null
                                                ? TimeUtil.getTimeAgo(
                                                    AppLocalizations.of(
                                                        context)!,
                                                    message.createdAt != null
                                                        ? message.createdAt!
                                                            .toDate()
                                                        : DateTime.now())
                                                : "",
                                            style: TextStyles.textSmall
                                                .copyWith(
                                                    color: AppColors
                                                        .textSubtitleColor),
                                          )
                                        : const _Shimmer(
                                            width: 40,
                                            height: 15,
                                          ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      );
    } else {
      return const Offstage();
    }
  }
}

class _Shimmer extends StatelessWidget {
  const _Shimmer({
    Key? key,
    required this.width,
    required this.height,
  }) : super(key: key);

  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Container(
          color: Colors.white,
        ),
      ),
    );
  }
}

class _MessageShimmer extends StatelessWidget {
  const _MessageShimmer({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Align(
        alignment: Alignment.center,
        child: SizedBox(
          height: 15,
          child: Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              color: Colors.white,
              margin: const EdgeInsetsDirectional.only(
                end: 7,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
