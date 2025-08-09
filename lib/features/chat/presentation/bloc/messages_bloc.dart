import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/firebase_util.dart';
import '../../data/models/message_model.dart';
import '../../domain/repositories/message_repository.dart';
import 'messages_event.dart';
import 'messages_state.dart';

@injectable
class MessagesBloc extends Bloc<MessagesEvent, MessagesState> {
  final String? chatId;
  final MessageRepository _repository;
  final List<StreamSubscription> _itemsSubscriptions = [];
  List<QueryDocumentSnapshot<MessageModel>> lastFirstPage = [];
  MessagesBloc(this._repository, {this.chatId})
      : super(MessagesState.initial()) {
    on<LoadItems>((event, emit) => _mapLoadItems(event, emit));

    on<LoadNextItemsPage>(
      (event, emit) => _mapLoadNextItemsPage(event, emit),
      transformer: AppUtil.throttleDroppable(AppConsts.throttleDuration),
    );

    on<PageUpdated>((event, emit) => _mapPageUpdated(event, emit));

    on<FailureEvent>((event, emit) => _mapFailureEvent(event, emit));
  }

  void _mapLoadItems(LoadItems event, Emitter emit) {
    if (FirebaseUtil.auth.currentUser != null) {
      // let's notify that we are starting to load something
      emit(
        state.copyWith(
          status: MessagesStatus.loading,
          messages: const [],
          hasMoreData: true,
        ),
      );
      // since this is the first page, let's clean up any existing stream subscription
      for (var souscription in _itemsSubscriptions) {
        souscription.cancel();
      }
      _itemsSubscriptions.clear();
      // then we add a new subscription for the first page
      _itemsSubscriptions.add(
        _repository.getMessages(chatRoomId: chatId!).listen(
          (page) {
            // each time an update of the first page is received let's add a new event
            try {
              add(PageUpdated(0, page));
            } catch (e) {
              debugPrint(e.toString());
            }
          },
          onError: (error) {
            // if the subscription returns an error let's add a failure event instead
            add(const FailureEvent());
          },
        ),
      );
    }
  }

  void _mapLoadNextItemsPage(LoadNextItemsPage event, Emitter emit) {
    // if the repository doesn't have more events we do not need to do anything
    if (FirebaseUtil.auth.currentUser != null && state.hasMoreData) {
      // we usually want to load more pages without the user noticing, so we
      // will not emit( a loading status, but if you wish you could do it here
      // emit( state.copyWith(status: ListStatus.loading);

      // we retrieve the current number of pages and the last item of the list
      // since List index start at 0, the length of our list will be the new page number
      final newPageNumber = state.items.length;
      final lastItem = state.items.last;
      //we add a subscription for a new page, starting from the name and id of the last item
      _itemsSubscriptions.add(
        _repository
            .getMessages(
          chatRoomId: chatId!,
          documentSnapshot: lastItem,
          paginationSize: AppConsts.paginationSize,
        )
            .listen(
          (page) {
            // each time an update of this page is received let's add a new event
            add(PageUpdated(newPageNumber, page));
          },
          onError: (error) {
            // if the stream encounter an error let's add a FailureEvent instead.
            add(const FailureEvent());
          },
        ),
      );
    }
  }

  // this event mapping is in charge of updating our list each time an update is received
  void _mapPageUpdated(PageUpdated event, Emitter emit) {
    if (FirebaseUtil.auth.currentUser != null) {
      //let's retrieve our page and page number from the event
      final newPage = event.newPage;
      final pageNumber = event.pageNumber;

      var hasMoreData = state.hasMoreData;
      //we will copy the current list of pages and the current hasMoreEvents value
      var messages = List.of(state.messages);
      if (pageNumber == 0) {
        if (lastFirstPage.isNotEmpty) {
          List<QueryDocumentSnapshot<MessageModel>> newPageData =
              List.from(newPage);
          for (var message in lastFirstPage) {
            newPageData
                .removeWhere((newMessage) => newMessage.id == message.id);
          }

          for (var i = newPageData.length - 1; i >= 0; i--) {
            messages.insert(0, newPageData[i]);
          }
        } else {
          hasMoreData = newPage.length == AppConsts.paginationSize;
          messages.addAll(newPage);
        }

        lastFirstPage.clear();
        lastFirstPage.addAll(newPage);
      } else {
        if (newPage.isNotEmpty) {
          hasMoreData = newPage.length == AppConsts.paginationSize;
          messages.addAll(newPage);
        } else {
          hasMoreData = false;
        }
      }

      updateSeenStatus(messages);

      emit(
        state.copyWith(
          status: MessagesStatus.success,
          messages: messages,
          hasMoreData: hasMoreData,
        ),
      );
    }
  }

  final _db = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  Future<void> updateSeenStatus(
      List<QueryDocumentSnapshot<MessageModel>> messages) async {
    if (_auth.currentUser != null) {
      final myId = _auth.currentUser!.uid;
      final batch = _db.batch();

      try {
        batch.update(
          _db.collection(AppConsts.users).doc(myId),
          {
            AppConsts.lastWriteTimestamp: FieldValue.serverTimestamp(),
          },
        );
        int updateCount = 0;
        for (var message in messages) {
          if (message.data().receiverId == myId &&
              message.data().isSeen == false) {
            final messageRef = _db
                .collection(AppConsts.messages)
                .doc(message.data().messageId);

            updateCount = updateCount + 1;

            batch.update(messageRef, {
              "IsSeen": true,
            });
          }
        }

        if (updateCount > 0) {
          batch.commit().then((value) => debugPrint("Updated seen status"));
        }
      } catch (e) {
        debugPrint(e.toString());
      }
    }
  }

  // this event just emit( a failure state in case of error
  void _mapFailureEvent(FailureEvent event, Emitter emit) {
    emit(
      state.copyWith(
        status: MessagesStatus.failure,
      ),
    );
  }
}
