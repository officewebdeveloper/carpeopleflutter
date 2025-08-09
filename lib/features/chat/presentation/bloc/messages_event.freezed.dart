// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'messages_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$MessagesEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadItems,
    required TResult Function() loadNextItemsPage,
    required TResult Function(
            int pageNumber, List<QueryDocumentSnapshot<MessageModel>> newPage)
        pageUpdated,
    required TResult Function() failureEvent,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadItems,
    TResult? Function()? loadNextItemsPage,
    TResult? Function(
            int pageNumber, List<QueryDocumentSnapshot<MessageModel>> newPage)?
        pageUpdated,
    TResult? Function()? failureEvent,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadItems,
    TResult Function()? loadNextItemsPage,
    TResult Function(
            int pageNumber, List<QueryDocumentSnapshot<MessageModel>> newPage)?
        pageUpdated,
    TResult Function()? failureEvent,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadItems value) loadItems,
    required TResult Function(LoadNextItemsPage value) loadNextItemsPage,
    required TResult Function(PageUpdated value) pageUpdated,
    required TResult Function(FailureEvent value) failureEvent,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadItems value)? loadItems,
    TResult? Function(LoadNextItemsPage value)? loadNextItemsPage,
    TResult? Function(PageUpdated value)? pageUpdated,
    TResult? Function(FailureEvent value)? failureEvent,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadItems value)? loadItems,
    TResult Function(LoadNextItemsPage value)? loadNextItemsPage,
    TResult Function(PageUpdated value)? pageUpdated,
    TResult Function(FailureEvent value)? failureEvent,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MessagesEventCopyWith<$Res> {
  factory $MessagesEventCopyWith(
          MessagesEvent value, $Res Function(MessagesEvent) then) =
      _$MessagesEventCopyWithImpl<$Res, MessagesEvent>;
}

/// @nodoc
class _$MessagesEventCopyWithImpl<$Res, $Val extends MessagesEvent>
    implements $MessagesEventCopyWith<$Res> {
  _$MessagesEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MessagesEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$LoadItemsImplCopyWith<$Res> {
  factory _$$LoadItemsImplCopyWith(
          _$LoadItemsImpl value, $Res Function(_$LoadItemsImpl) then) =
      __$$LoadItemsImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadItemsImplCopyWithImpl<$Res>
    extends _$MessagesEventCopyWithImpl<$Res, _$LoadItemsImpl>
    implements _$$LoadItemsImplCopyWith<$Res> {
  __$$LoadItemsImplCopyWithImpl(
      _$LoadItemsImpl _value, $Res Function(_$LoadItemsImpl) _then)
      : super(_value, _then);

  /// Create a copy of MessagesEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadItemsImpl implements LoadItems {
  const _$LoadItemsImpl();

  @override
  String toString() {
    return 'MessagesEvent.loadItems()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadItemsImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadItems,
    required TResult Function() loadNextItemsPage,
    required TResult Function(
            int pageNumber, List<QueryDocumentSnapshot<MessageModel>> newPage)
        pageUpdated,
    required TResult Function() failureEvent,
  }) {
    return loadItems();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadItems,
    TResult? Function()? loadNextItemsPage,
    TResult? Function(
            int pageNumber, List<QueryDocumentSnapshot<MessageModel>> newPage)?
        pageUpdated,
    TResult? Function()? failureEvent,
  }) {
    return loadItems?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadItems,
    TResult Function()? loadNextItemsPage,
    TResult Function(
            int pageNumber, List<QueryDocumentSnapshot<MessageModel>> newPage)?
        pageUpdated,
    TResult Function()? failureEvent,
    required TResult orElse(),
  }) {
    if (loadItems != null) {
      return loadItems();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadItems value) loadItems,
    required TResult Function(LoadNextItemsPage value) loadNextItemsPage,
    required TResult Function(PageUpdated value) pageUpdated,
    required TResult Function(FailureEvent value) failureEvent,
  }) {
    return loadItems(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadItems value)? loadItems,
    TResult? Function(LoadNextItemsPage value)? loadNextItemsPage,
    TResult? Function(PageUpdated value)? pageUpdated,
    TResult? Function(FailureEvent value)? failureEvent,
  }) {
    return loadItems?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadItems value)? loadItems,
    TResult Function(LoadNextItemsPage value)? loadNextItemsPage,
    TResult Function(PageUpdated value)? pageUpdated,
    TResult Function(FailureEvent value)? failureEvent,
    required TResult orElse(),
  }) {
    if (loadItems != null) {
      return loadItems(this);
    }
    return orElse();
  }
}

abstract class LoadItems implements MessagesEvent {
  const factory LoadItems() = _$LoadItemsImpl;
}

/// @nodoc
abstract class _$$LoadNextItemsPageImplCopyWith<$Res> {
  factory _$$LoadNextItemsPageImplCopyWith(_$LoadNextItemsPageImpl value,
          $Res Function(_$LoadNextItemsPageImpl) then) =
      __$$LoadNextItemsPageImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadNextItemsPageImplCopyWithImpl<$Res>
    extends _$MessagesEventCopyWithImpl<$Res, _$LoadNextItemsPageImpl>
    implements _$$LoadNextItemsPageImplCopyWith<$Res> {
  __$$LoadNextItemsPageImplCopyWithImpl(_$LoadNextItemsPageImpl _value,
      $Res Function(_$LoadNextItemsPageImpl) _then)
      : super(_value, _then);

  /// Create a copy of MessagesEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadNextItemsPageImpl implements LoadNextItemsPage {
  const _$LoadNextItemsPageImpl();

  @override
  String toString() {
    return 'MessagesEvent.loadNextItemsPage()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadNextItemsPageImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadItems,
    required TResult Function() loadNextItemsPage,
    required TResult Function(
            int pageNumber, List<QueryDocumentSnapshot<MessageModel>> newPage)
        pageUpdated,
    required TResult Function() failureEvent,
  }) {
    return loadNextItemsPage();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadItems,
    TResult? Function()? loadNextItemsPage,
    TResult? Function(
            int pageNumber, List<QueryDocumentSnapshot<MessageModel>> newPage)?
        pageUpdated,
    TResult? Function()? failureEvent,
  }) {
    return loadNextItemsPage?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadItems,
    TResult Function()? loadNextItemsPage,
    TResult Function(
            int pageNumber, List<QueryDocumentSnapshot<MessageModel>> newPage)?
        pageUpdated,
    TResult Function()? failureEvent,
    required TResult orElse(),
  }) {
    if (loadNextItemsPage != null) {
      return loadNextItemsPage();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadItems value) loadItems,
    required TResult Function(LoadNextItemsPage value) loadNextItemsPage,
    required TResult Function(PageUpdated value) pageUpdated,
    required TResult Function(FailureEvent value) failureEvent,
  }) {
    return loadNextItemsPage(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadItems value)? loadItems,
    TResult? Function(LoadNextItemsPage value)? loadNextItemsPage,
    TResult? Function(PageUpdated value)? pageUpdated,
    TResult? Function(FailureEvent value)? failureEvent,
  }) {
    return loadNextItemsPage?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadItems value)? loadItems,
    TResult Function(LoadNextItemsPage value)? loadNextItemsPage,
    TResult Function(PageUpdated value)? pageUpdated,
    TResult Function(FailureEvent value)? failureEvent,
    required TResult orElse(),
  }) {
    if (loadNextItemsPage != null) {
      return loadNextItemsPage(this);
    }
    return orElse();
  }
}

abstract class LoadNextItemsPage implements MessagesEvent {
  const factory LoadNextItemsPage() = _$LoadNextItemsPageImpl;
}

/// @nodoc
abstract class _$$PageUpdatedImplCopyWith<$Res> {
  factory _$$PageUpdatedImplCopyWith(
          _$PageUpdatedImpl value, $Res Function(_$PageUpdatedImpl) then) =
      __$$PageUpdatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {int pageNumber, List<QueryDocumentSnapshot<MessageModel>> newPage});
}

/// @nodoc
class __$$PageUpdatedImplCopyWithImpl<$Res>
    extends _$MessagesEventCopyWithImpl<$Res, _$PageUpdatedImpl>
    implements _$$PageUpdatedImplCopyWith<$Res> {
  __$$PageUpdatedImplCopyWithImpl(
      _$PageUpdatedImpl _value, $Res Function(_$PageUpdatedImpl) _then)
      : super(_value, _then);

  /// Create a copy of MessagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pageNumber = null,
    Object? newPage = null,
  }) {
    return _then(_$PageUpdatedImpl(
      null == pageNumber
          ? _value.pageNumber
          : pageNumber // ignore: cast_nullable_to_non_nullable
              as int,
      null == newPage
          ? _value._newPage
          : newPage // ignore: cast_nullable_to_non_nullable
              as List<QueryDocumentSnapshot<MessageModel>>,
    ));
  }
}

/// @nodoc

class _$PageUpdatedImpl implements PageUpdated {
  const _$PageUpdatedImpl(
      this.pageNumber, final List<QueryDocumentSnapshot<MessageModel>> newPage)
      : _newPage = newPage;

  @override
  final int pageNumber;
  final List<QueryDocumentSnapshot<MessageModel>> _newPage;
  @override
  List<QueryDocumentSnapshot<MessageModel>> get newPage {
    if (_newPage is EqualUnmodifiableListView) return _newPage;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_newPage);
  }

  @override
  String toString() {
    return 'MessagesEvent.pageUpdated(pageNumber: $pageNumber, newPage: $newPage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PageUpdatedImpl &&
            (identical(other.pageNumber, pageNumber) ||
                other.pageNumber == pageNumber) &&
            const DeepCollectionEquality().equals(other._newPage, _newPage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, pageNumber, const DeepCollectionEquality().hash(_newPage));

  /// Create a copy of MessagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PageUpdatedImplCopyWith<_$PageUpdatedImpl> get copyWith =>
      __$$PageUpdatedImplCopyWithImpl<_$PageUpdatedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadItems,
    required TResult Function() loadNextItemsPage,
    required TResult Function(
            int pageNumber, List<QueryDocumentSnapshot<MessageModel>> newPage)
        pageUpdated,
    required TResult Function() failureEvent,
  }) {
    return pageUpdated(pageNumber, newPage);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadItems,
    TResult? Function()? loadNextItemsPage,
    TResult? Function(
            int pageNumber, List<QueryDocumentSnapshot<MessageModel>> newPage)?
        pageUpdated,
    TResult? Function()? failureEvent,
  }) {
    return pageUpdated?.call(pageNumber, newPage);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadItems,
    TResult Function()? loadNextItemsPage,
    TResult Function(
            int pageNumber, List<QueryDocumentSnapshot<MessageModel>> newPage)?
        pageUpdated,
    TResult Function()? failureEvent,
    required TResult orElse(),
  }) {
    if (pageUpdated != null) {
      return pageUpdated(pageNumber, newPage);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadItems value) loadItems,
    required TResult Function(LoadNextItemsPage value) loadNextItemsPage,
    required TResult Function(PageUpdated value) pageUpdated,
    required TResult Function(FailureEvent value) failureEvent,
  }) {
    return pageUpdated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadItems value)? loadItems,
    TResult? Function(LoadNextItemsPage value)? loadNextItemsPage,
    TResult? Function(PageUpdated value)? pageUpdated,
    TResult? Function(FailureEvent value)? failureEvent,
  }) {
    return pageUpdated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadItems value)? loadItems,
    TResult Function(LoadNextItemsPage value)? loadNextItemsPage,
    TResult Function(PageUpdated value)? pageUpdated,
    TResult Function(FailureEvent value)? failureEvent,
    required TResult orElse(),
  }) {
    if (pageUpdated != null) {
      return pageUpdated(this);
    }
    return orElse();
  }
}

abstract class PageUpdated implements MessagesEvent {
  const factory PageUpdated(final int pageNumber,
          final List<QueryDocumentSnapshot<MessageModel>> newPage) =
      _$PageUpdatedImpl;

  int get pageNumber;
  List<QueryDocumentSnapshot<MessageModel>> get newPage;

  /// Create a copy of MessagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PageUpdatedImplCopyWith<_$PageUpdatedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailureEventImplCopyWith<$Res> {
  factory _$$FailureEventImplCopyWith(
          _$FailureEventImpl value, $Res Function(_$FailureEventImpl) then) =
      __$$FailureEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$FailureEventImplCopyWithImpl<$Res>
    extends _$MessagesEventCopyWithImpl<$Res, _$FailureEventImpl>
    implements _$$FailureEventImplCopyWith<$Res> {
  __$$FailureEventImplCopyWithImpl(
      _$FailureEventImpl _value, $Res Function(_$FailureEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of MessagesEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$FailureEventImpl implements FailureEvent {
  const _$FailureEventImpl();

  @override
  String toString() {
    return 'MessagesEvent.failureEvent()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$FailureEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadItems,
    required TResult Function() loadNextItemsPage,
    required TResult Function(
            int pageNumber, List<QueryDocumentSnapshot<MessageModel>> newPage)
        pageUpdated,
    required TResult Function() failureEvent,
  }) {
    return failureEvent();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadItems,
    TResult? Function()? loadNextItemsPage,
    TResult? Function(
            int pageNumber, List<QueryDocumentSnapshot<MessageModel>> newPage)?
        pageUpdated,
    TResult? Function()? failureEvent,
  }) {
    return failureEvent?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadItems,
    TResult Function()? loadNextItemsPage,
    TResult Function(
            int pageNumber, List<QueryDocumentSnapshot<MessageModel>> newPage)?
        pageUpdated,
    TResult Function()? failureEvent,
    required TResult orElse(),
  }) {
    if (failureEvent != null) {
      return failureEvent();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadItems value) loadItems,
    required TResult Function(LoadNextItemsPage value) loadNextItemsPage,
    required TResult Function(PageUpdated value) pageUpdated,
    required TResult Function(FailureEvent value) failureEvent,
  }) {
    return failureEvent(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadItems value)? loadItems,
    TResult? Function(LoadNextItemsPage value)? loadNextItemsPage,
    TResult? Function(PageUpdated value)? pageUpdated,
    TResult? Function(FailureEvent value)? failureEvent,
  }) {
    return failureEvent?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadItems value)? loadItems,
    TResult Function(LoadNextItemsPage value)? loadNextItemsPage,
    TResult Function(PageUpdated value)? pageUpdated,
    TResult Function(FailureEvent value)? failureEvent,
    required TResult orElse(),
  }) {
    if (failureEvent != null) {
      return failureEvent(this);
    }
    return orElse();
  }
}

abstract class FailureEvent implements MessagesEvent {
  const factory FailureEvent() = _$FailureEventImpl;
}
