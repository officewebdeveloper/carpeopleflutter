// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chats_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ChatsEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadChatItems,
    required TResult Function() loadNextChatItemsPage,
    required TResult Function(
            int pageNumber, List<QueryDocumentSnapshot<ChatRoomModel>> newPage)
        chatsPageUpdated,
    required TResult Function() chatsFailureEvent,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadChatItems,
    TResult? Function()? loadNextChatItemsPage,
    TResult? Function(
            int pageNumber, List<QueryDocumentSnapshot<ChatRoomModel>> newPage)?
        chatsPageUpdated,
    TResult? Function()? chatsFailureEvent,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadChatItems,
    TResult Function()? loadNextChatItemsPage,
    TResult Function(
            int pageNumber, List<QueryDocumentSnapshot<ChatRoomModel>> newPage)?
        chatsPageUpdated,
    TResult Function()? chatsFailureEvent,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadChatItems value) loadChatItems,
    required TResult Function(LoadNextChatItemsPage value)
        loadNextChatItemsPage,
    required TResult Function(ChatsPageUpdated value) chatsPageUpdated,
    required TResult Function(ChatsFailureEvent value) chatsFailureEvent,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadChatItems value)? loadChatItems,
    TResult? Function(LoadNextChatItemsPage value)? loadNextChatItemsPage,
    TResult? Function(ChatsPageUpdated value)? chatsPageUpdated,
    TResult? Function(ChatsFailureEvent value)? chatsFailureEvent,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadChatItems value)? loadChatItems,
    TResult Function(LoadNextChatItemsPage value)? loadNextChatItemsPage,
    TResult Function(ChatsPageUpdated value)? chatsPageUpdated,
    TResult Function(ChatsFailureEvent value)? chatsFailureEvent,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatsEventCopyWith<$Res> {
  factory $ChatsEventCopyWith(
          ChatsEvent value, $Res Function(ChatsEvent) then) =
      _$ChatsEventCopyWithImpl<$Res, ChatsEvent>;
}

/// @nodoc
class _$ChatsEventCopyWithImpl<$Res, $Val extends ChatsEvent>
    implements $ChatsEventCopyWith<$Res> {
  _$ChatsEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChatsEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$LoadChatItemsImplCopyWith<$Res> {
  factory _$$LoadChatItemsImplCopyWith(
          _$LoadChatItemsImpl value, $Res Function(_$LoadChatItemsImpl) then) =
      __$$LoadChatItemsImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadChatItemsImplCopyWithImpl<$Res>
    extends _$ChatsEventCopyWithImpl<$Res, _$LoadChatItemsImpl>
    implements _$$LoadChatItemsImplCopyWith<$Res> {
  __$$LoadChatItemsImplCopyWithImpl(
      _$LoadChatItemsImpl _value, $Res Function(_$LoadChatItemsImpl) _then)
      : super(_value, _then);

  /// Create a copy of ChatsEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadChatItemsImpl implements LoadChatItems {
  const _$LoadChatItemsImpl();

  @override
  String toString() {
    return 'ChatsEvent.loadChatItems()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadChatItemsImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadChatItems,
    required TResult Function() loadNextChatItemsPage,
    required TResult Function(
            int pageNumber, List<QueryDocumentSnapshot<ChatRoomModel>> newPage)
        chatsPageUpdated,
    required TResult Function() chatsFailureEvent,
  }) {
    return loadChatItems();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadChatItems,
    TResult? Function()? loadNextChatItemsPage,
    TResult? Function(
            int pageNumber, List<QueryDocumentSnapshot<ChatRoomModel>> newPage)?
        chatsPageUpdated,
    TResult? Function()? chatsFailureEvent,
  }) {
    return loadChatItems?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadChatItems,
    TResult Function()? loadNextChatItemsPage,
    TResult Function(
            int pageNumber, List<QueryDocumentSnapshot<ChatRoomModel>> newPage)?
        chatsPageUpdated,
    TResult Function()? chatsFailureEvent,
    required TResult orElse(),
  }) {
    if (loadChatItems != null) {
      return loadChatItems();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadChatItems value) loadChatItems,
    required TResult Function(LoadNextChatItemsPage value)
        loadNextChatItemsPage,
    required TResult Function(ChatsPageUpdated value) chatsPageUpdated,
    required TResult Function(ChatsFailureEvent value) chatsFailureEvent,
  }) {
    return loadChatItems(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadChatItems value)? loadChatItems,
    TResult? Function(LoadNextChatItemsPage value)? loadNextChatItemsPage,
    TResult? Function(ChatsPageUpdated value)? chatsPageUpdated,
    TResult? Function(ChatsFailureEvent value)? chatsFailureEvent,
  }) {
    return loadChatItems?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadChatItems value)? loadChatItems,
    TResult Function(LoadNextChatItemsPage value)? loadNextChatItemsPage,
    TResult Function(ChatsPageUpdated value)? chatsPageUpdated,
    TResult Function(ChatsFailureEvent value)? chatsFailureEvent,
    required TResult orElse(),
  }) {
    if (loadChatItems != null) {
      return loadChatItems(this);
    }
    return orElse();
  }
}

abstract class LoadChatItems implements ChatsEvent {
  const factory LoadChatItems() = _$LoadChatItemsImpl;
}

/// @nodoc
abstract class _$$LoadNextChatItemsPageImplCopyWith<$Res> {
  factory _$$LoadNextChatItemsPageImplCopyWith(
          _$LoadNextChatItemsPageImpl value,
          $Res Function(_$LoadNextChatItemsPageImpl) then) =
      __$$LoadNextChatItemsPageImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadNextChatItemsPageImplCopyWithImpl<$Res>
    extends _$ChatsEventCopyWithImpl<$Res, _$LoadNextChatItemsPageImpl>
    implements _$$LoadNextChatItemsPageImplCopyWith<$Res> {
  __$$LoadNextChatItemsPageImplCopyWithImpl(_$LoadNextChatItemsPageImpl _value,
      $Res Function(_$LoadNextChatItemsPageImpl) _then)
      : super(_value, _then);

  /// Create a copy of ChatsEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadNextChatItemsPageImpl implements LoadNextChatItemsPage {
  const _$LoadNextChatItemsPageImpl();

  @override
  String toString() {
    return 'ChatsEvent.loadNextChatItemsPage()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadNextChatItemsPageImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadChatItems,
    required TResult Function() loadNextChatItemsPage,
    required TResult Function(
            int pageNumber, List<QueryDocumentSnapshot<ChatRoomModel>> newPage)
        chatsPageUpdated,
    required TResult Function() chatsFailureEvent,
  }) {
    return loadNextChatItemsPage();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadChatItems,
    TResult? Function()? loadNextChatItemsPage,
    TResult? Function(
            int pageNumber, List<QueryDocumentSnapshot<ChatRoomModel>> newPage)?
        chatsPageUpdated,
    TResult? Function()? chatsFailureEvent,
  }) {
    return loadNextChatItemsPage?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadChatItems,
    TResult Function()? loadNextChatItemsPage,
    TResult Function(
            int pageNumber, List<QueryDocumentSnapshot<ChatRoomModel>> newPage)?
        chatsPageUpdated,
    TResult Function()? chatsFailureEvent,
    required TResult orElse(),
  }) {
    if (loadNextChatItemsPage != null) {
      return loadNextChatItemsPage();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadChatItems value) loadChatItems,
    required TResult Function(LoadNextChatItemsPage value)
        loadNextChatItemsPage,
    required TResult Function(ChatsPageUpdated value) chatsPageUpdated,
    required TResult Function(ChatsFailureEvent value) chatsFailureEvent,
  }) {
    return loadNextChatItemsPage(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadChatItems value)? loadChatItems,
    TResult? Function(LoadNextChatItemsPage value)? loadNextChatItemsPage,
    TResult? Function(ChatsPageUpdated value)? chatsPageUpdated,
    TResult? Function(ChatsFailureEvent value)? chatsFailureEvent,
  }) {
    return loadNextChatItemsPage?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadChatItems value)? loadChatItems,
    TResult Function(LoadNextChatItemsPage value)? loadNextChatItemsPage,
    TResult Function(ChatsPageUpdated value)? chatsPageUpdated,
    TResult Function(ChatsFailureEvent value)? chatsFailureEvent,
    required TResult orElse(),
  }) {
    if (loadNextChatItemsPage != null) {
      return loadNextChatItemsPage(this);
    }
    return orElse();
  }
}

abstract class LoadNextChatItemsPage implements ChatsEvent {
  const factory LoadNextChatItemsPage() = _$LoadNextChatItemsPageImpl;
}

/// @nodoc
abstract class _$$ChatsPageUpdatedImplCopyWith<$Res> {
  factory _$$ChatsPageUpdatedImplCopyWith(_$ChatsPageUpdatedImpl value,
          $Res Function(_$ChatsPageUpdatedImpl) then) =
      __$$ChatsPageUpdatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {int pageNumber, List<QueryDocumentSnapshot<ChatRoomModel>> newPage});
}

/// @nodoc
class __$$ChatsPageUpdatedImplCopyWithImpl<$Res>
    extends _$ChatsEventCopyWithImpl<$Res, _$ChatsPageUpdatedImpl>
    implements _$$ChatsPageUpdatedImplCopyWith<$Res> {
  __$$ChatsPageUpdatedImplCopyWithImpl(_$ChatsPageUpdatedImpl _value,
      $Res Function(_$ChatsPageUpdatedImpl) _then)
      : super(_value, _then);

  /// Create a copy of ChatsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pageNumber = null,
    Object? newPage = null,
  }) {
    return _then(_$ChatsPageUpdatedImpl(
      null == pageNumber
          ? _value.pageNumber
          : pageNumber // ignore: cast_nullable_to_non_nullable
              as int,
      null == newPage
          ? _value._newPage
          : newPage // ignore: cast_nullable_to_non_nullable
              as List<QueryDocumentSnapshot<ChatRoomModel>>,
    ));
  }
}

/// @nodoc

class _$ChatsPageUpdatedImpl implements ChatsPageUpdated {
  const _$ChatsPageUpdatedImpl(
      this.pageNumber, final List<QueryDocumentSnapshot<ChatRoomModel>> newPage)
      : _newPage = newPage;

  @override
  final int pageNumber;
  final List<QueryDocumentSnapshot<ChatRoomModel>> _newPage;
  @override
  List<QueryDocumentSnapshot<ChatRoomModel>> get newPage {
    if (_newPage is EqualUnmodifiableListView) return _newPage;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_newPage);
  }

  @override
  String toString() {
    return 'ChatsEvent.chatsPageUpdated(pageNumber: $pageNumber, newPage: $newPage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChatsPageUpdatedImpl &&
            (identical(other.pageNumber, pageNumber) ||
                other.pageNumber == pageNumber) &&
            const DeepCollectionEquality().equals(other._newPage, _newPage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, pageNumber, const DeepCollectionEquality().hash(_newPage));

  /// Create a copy of ChatsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChatsPageUpdatedImplCopyWith<_$ChatsPageUpdatedImpl> get copyWith =>
      __$$ChatsPageUpdatedImplCopyWithImpl<_$ChatsPageUpdatedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadChatItems,
    required TResult Function() loadNextChatItemsPage,
    required TResult Function(
            int pageNumber, List<QueryDocumentSnapshot<ChatRoomModel>> newPage)
        chatsPageUpdated,
    required TResult Function() chatsFailureEvent,
  }) {
    return chatsPageUpdated(pageNumber, newPage);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadChatItems,
    TResult? Function()? loadNextChatItemsPage,
    TResult? Function(
            int pageNumber, List<QueryDocumentSnapshot<ChatRoomModel>> newPage)?
        chatsPageUpdated,
    TResult? Function()? chatsFailureEvent,
  }) {
    return chatsPageUpdated?.call(pageNumber, newPage);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadChatItems,
    TResult Function()? loadNextChatItemsPage,
    TResult Function(
            int pageNumber, List<QueryDocumentSnapshot<ChatRoomModel>> newPage)?
        chatsPageUpdated,
    TResult Function()? chatsFailureEvent,
    required TResult orElse(),
  }) {
    if (chatsPageUpdated != null) {
      return chatsPageUpdated(pageNumber, newPage);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadChatItems value) loadChatItems,
    required TResult Function(LoadNextChatItemsPage value)
        loadNextChatItemsPage,
    required TResult Function(ChatsPageUpdated value) chatsPageUpdated,
    required TResult Function(ChatsFailureEvent value) chatsFailureEvent,
  }) {
    return chatsPageUpdated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadChatItems value)? loadChatItems,
    TResult? Function(LoadNextChatItemsPage value)? loadNextChatItemsPage,
    TResult? Function(ChatsPageUpdated value)? chatsPageUpdated,
    TResult? Function(ChatsFailureEvent value)? chatsFailureEvent,
  }) {
    return chatsPageUpdated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadChatItems value)? loadChatItems,
    TResult Function(LoadNextChatItemsPage value)? loadNextChatItemsPage,
    TResult Function(ChatsPageUpdated value)? chatsPageUpdated,
    TResult Function(ChatsFailureEvent value)? chatsFailureEvent,
    required TResult orElse(),
  }) {
    if (chatsPageUpdated != null) {
      return chatsPageUpdated(this);
    }
    return orElse();
  }
}

abstract class ChatsPageUpdated implements ChatsEvent {
  const factory ChatsPageUpdated(final int pageNumber,
          final List<QueryDocumentSnapshot<ChatRoomModel>> newPage) =
      _$ChatsPageUpdatedImpl;

  int get pageNumber;
  List<QueryDocumentSnapshot<ChatRoomModel>> get newPage;

  /// Create a copy of ChatsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChatsPageUpdatedImplCopyWith<_$ChatsPageUpdatedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ChatsFailureEventImplCopyWith<$Res> {
  factory _$$ChatsFailureEventImplCopyWith(_$ChatsFailureEventImpl value,
          $Res Function(_$ChatsFailureEventImpl) then) =
      __$$ChatsFailureEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ChatsFailureEventImplCopyWithImpl<$Res>
    extends _$ChatsEventCopyWithImpl<$Res, _$ChatsFailureEventImpl>
    implements _$$ChatsFailureEventImplCopyWith<$Res> {
  __$$ChatsFailureEventImplCopyWithImpl(_$ChatsFailureEventImpl _value,
      $Res Function(_$ChatsFailureEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of ChatsEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ChatsFailureEventImpl implements ChatsFailureEvent {
  const _$ChatsFailureEventImpl();

  @override
  String toString() {
    return 'ChatsEvent.chatsFailureEvent()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ChatsFailureEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadChatItems,
    required TResult Function() loadNextChatItemsPage,
    required TResult Function(
            int pageNumber, List<QueryDocumentSnapshot<ChatRoomModel>> newPage)
        chatsPageUpdated,
    required TResult Function() chatsFailureEvent,
  }) {
    return chatsFailureEvent();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadChatItems,
    TResult? Function()? loadNextChatItemsPage,
    TResult? Function(
            int pageNumber, List<QueryDocumentSnapshot<ChatRoomModel>> newPage)?
        chatsPageUpdated,
    TResult? Function()? chatsFailureEvent,
  }) {
    return chatsFailureEvent?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadChatItems,
    TResult Function()? loadNextChatItemsPage,
    TResult Function(
            int pageNumber, List<QueryDocumentSnapshot<ChatRoomModel>> newPage)?
        chatsPageUpdated,
    TResult Function()? chatsFailureEvent,
    required TResult orElse(),
  }) {
    if (chatsFailureEvent != null) {
      return chatsFailureEvent();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadChatItems value) loadChatItems,
    required TResult Function(LoadNextChatItemsPage value)
        loadNextChatItemsPage,
    required TResult Function(ChatsPageUpdated value) chatsPageUpdated,
    required TResult Function(ChatsFailureEvent value) chatsFailureEvent,
  }) {
    return chatsFailureEvent(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadChatItems value)? loadChatItems,
    TResult? Function(LoadNextChatItemsPage value)? loadNextChatItemsPage,
    TResult? Function(ChatsPageUpdated value)? chatsPageUpdated,
    TResult? Function(ChatsFailureEvent value)? chatsFailureEvent,
  }) {
    return chatsFailureEvent?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadChatItems value)? loadChatItems,
    TResult Function(LoadNextChatItemsPage value)? loadNextChatItemsPage,
    TResult Function(ChatsPageUpdated value)? chatsPageUpdated,
    TResult Function(ChatsFailureEvent value)? chatsFailureEvent,
    required TResult orElse(),
  }) {
    if (chatsFailureEvent != null) {
      return chatsFailureEvent(this);
    }
    return orElse();
  }
}

abstract class ChatsFailureEvent implements ChatsEvent {
  const factory ChatsFailureEvent() = _$ChatsFailureEventImpl;
}
