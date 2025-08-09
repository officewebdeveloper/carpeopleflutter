import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/firebase_util.dart';
import '../../domain/repositories/chats_repository.dart';
import 'chats_event.dart';
import 'chats_state.dart';

@injectable
class ChatsBloc extends Bloc<ChatsEvent, ChatsState> {
  final ChatsRepository _repository;
  final List<StreamSubscription> _itemsSubscriptions = [];
  ChatsBloc(this._repository) : super(ChatsState.initial()) {
    on<LoadChatItems>((event, emit) => _mapLoadItems(event, emit));

    on<LoadNextChatItemsPage>(
      (event, emit) => _mapLoadNextItemsPage(event, emit),
      transformer: AppUtil.throttleDroppable(AppConsts.throttleDuration),
    );

    on<ChatsPageUpdated>((event, emit) => _mapPageUpdated(event, emit));

    on<ChatsFailureEvent>((event, emit) => _mapFailureEvent(event, emit));
  }

  void _mapLoadItems(LoadChatItems event, Emitter emit) {
    if (FirebaseUtil.auth.currentUser != null) {
      // let's notify that we are starting to load something
      emit(
        state.copyWith(
          status: ChatsStatus.loading,
          chatsPages: const [],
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
        _repository.getChats().listen(
          (page) {
            // each time an update of the first page is received let's add a new event
            add(ChatsPageUpdated(0, page));
          },
          onError: (error) {
            // if the subscription returns an error let's add a failure event instead
            add(const ChatsFailureEvent());
          },
        ),
      );
    }
  }

  void _mapLoadNextItemsPage(LoadNextChatItemsPage event, Emitter emit) {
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
            .getChats(
          documentSnapshot: lastItem,
          paginationSize: AppConsts.paginationSize,
        )
            .listen(
          (page) {
            // each time an update of this page is received let's add a new event
            add(ChatsPageUpdated(newPageNumber, page));
          },
          onError: (error) {
            // if the stream encounter an error let's add a FailureEvent instead.
            add(const ChatsFailureEvent());
          },
        ),
      );
    }
  }

  // this event mapping is in charge of updating our list each time an update is received
  void _mapPageUpdated(ChatsPageUpdated event, Emitter emit) {
    if (FirebaseUtil.auth.currentUser != null) {
      //let's retrieve our page and page number from the event
      final newPage = event.newPage;
      final pageNumber = event.pageNumber;
      //we will copy the current list of pages and the current hasMoreEvents value
      var chatsPages = List.of(state.chatsPages);
      var hasMoreData = state.hasMoreData;

      //to manage insertion and deletaion in the list that could alter our paging
      //we will reset the list once such change is detected.
      bool reset = false;

      //if it's a new page we simmply add it to the list of pages and check if more events are available
      if (chatsPages.length <= pageNumber) {
        chatsPages.add(newPage);
        hasMoreData = newPage.length == AppConsts.paginationSize;
      }
      //if it's the last page and the page is not empty (if it is empty, the updated page is
      //necessarely empty because of a delete. In this case by our logic it is better to reload the list
      //this is to prevent some minor side effect
      else if (pageNumber == chatsPages.length - 1 && newPage.isNotEmpty) {
        hasMoreData = newPage.length == AppConsts.paginationSize;
        chatsPages[pageNumber] = newPage;
      }
      //if the page is identical  we can check if a previous page changed because of insertion or deletion
      // by comparing the id of each event in the existing and updated page
      // in this exemple our elements have an id to be compared
      else if (newPage.length == chatsPages[pageNumber].length &&
          newPage.map((e) => e.id).every(
                (e) => chatsPages[pageNumber].map((e) => e.id).contains(e),
              )) {
        chatsPages[pageNumber] = newPage;
      }
      //else a previous page had insert/delete
      else {
        reset = true;
      }

      // either we reset the list
      if (reset) {
        add(const LoadChatItems());
      } else {
        //or we emit( a new state with the new ItemsPage list and updated hasMoreEvents value
        emit(
          state.copyWith(
            status: ChatsStatus.success,
            chatsPages: chatsPages,
            hasMoreData: hasMoreData,
          ),
        );
      }
    }
  }

  // this event just emit( a failure state in case of error
  void _mapFailureEvent(ChatsFailureEvent event, Emitter emit) {
    emit(
      state.copyWith(
        status: ChatsStatus.failure,
      ),
    );
  }
}
