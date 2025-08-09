// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chats_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ChatsState {
  ChatsStatus get status => throw _privateConstructorUsedError;
  List<List<QueryDocumentSnapshot<ChatRoomModel>>> get chatsPages =>
      throw _privateConstructorUsedError;
  bool get hasMoreData => throw _privateConstructorUsedError;

  /// Create a copy of ChatsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChatsStateCopyWith<ChatsState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatsStateCopyWith<$Res> {
  factory $ChatsStateCopyWith(
          ChatsState value, $Res Function(ChatsState) then) =
      _$ChatsStateCopyWithImpl<$Res, ChatsState>;
  @useResult
  $Res call(
      {ChatsStatus status,
      List<List<QueryDocumentSnapshot<ChatRoomModel>>> chatsPages,
      bool hasMoreData});
}

/// @nodoc
class _$ChatsStateCopyWithImpl<$Res, $Val extends ChatsState>
    implements $ChatsStateCopyWith<$Res> {
  _$ChatsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChatsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? chatsPages = null,
    Object? hasMoreData = null,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as ChatsStatus,
      chatsPages: null == chatsPages
          ? _value.chatsPages
          : chatsPages // ignore: cast_nullable_to_non_nullable
              as List<List<QueryDocumentSnapshot<ChatRoomModel>>>,
      hasMoreData: null == hasMoreData
          ? _value.hasMoreData
          : hasMoreData // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ChatsStateImplCopyWith<$Res>
    implements $ChatsStateCopyWith<$Res> {
  factory _$$ChatsStateImplCopyWith(
          _$ChatsStateImpl value, $Res Function(_$ChatsStateImpl) then) =
      __$$ChatsStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {ChatsStatus status,
      List<List<QueryDocumentSnapshot<ChatRoomModel>>> chatsPages,
      bool hasMoreData});
}

/// @nodoc
class __$$ChatsStateImplCopyWithImpl<$Res>
    extends _$ChatsStateCopyWithImpl<$Res, _$ChatsStateImpl>
    implements _$$ChatsStateImplCopyWith<$Res> {
  __$$ChatsStateImplCopyWithImpl(
      _$ChatsStateImpl _value, $Res Function(_$ChatsStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of ChatsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? chatsPages = null,
    Object? hasMoreData = null,
  }) {
    return _then(_$ChatsStateImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as ChatsStatus,
      chatsPages: null == chatsPages
          ? _value._chatsPages
          : chatsPages // ignore: cast_nullable_to_non_nullable
              as List<List<QueryDocumentSnapshot<ChatRoomModel>>>,
      hasMoreData: null == hasMoreData
          ? _value.hasMoreData
          : hasMoreData // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$ChatsStateImpl extends _ChatsState {
  _$ChatsStateImpl(
      {required this.status,
      required final List<List<QueryDocumentSnapshot<ChatRoomModel>>>
          chatsPages,
      required this.hasMoreData})
      : _chatsPages = chatsPages,
        super._();

  @override
  final ChatsStatus status;
  final List<List<QueryDocumentSnapshot<ChatRoomModel>>> _chatsPages;
  @override
  List<List<QueryDocumentSnapshot<ChatRoomModel>>> get chatsPages {
    if (_chatsPages is EqualUnmodifiableListView) return _chatsPages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_chatsPages);
  }

  @override
  final bool hasMoreData;

  @override
  String toString() {
    return 'ChatsState(status: $status, chatsPages: $chatsPages, hasMoreData: $hasMoreData)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChatsStateImpl &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other._chatsPages, _chatsPages) &&
            (identical(other.hasMoreData, hasMoreData) ||
                other.hasMoreData == hasMoreData));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status,
      const DeepCollectionEquality().hash(_chatsPages), hasMoreData);

  /// Create a copy of ChatsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChatsStateImplCopyWith<_$ChatsStateImpl> get copyWith =>
      __$$ChatsStateImplCopyWithImpl<_$ChatsStateImpl>(this, _$identity);
}

abstract class _ChatsState extends ChatsState {
  factory _ChatsState(
      {required final ChatsStatus status,
      required final List<List<QueryDocumentSnapshot<ChatRoomModel>>>
          chatsPages,
      required final bool hasMoreData}) = _$ChatsStateImpl;
  _ChatsState._() : super._();

  @override
  ChatsStatus get status;
  @override
  List<List<QueryDocumentSnapshot<ChatRoomModel>>> get chatsPages;
  @override
  bool get hasMoreData;

  /// Create a copy of ChatsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChatsStateImplCopyWith<_$ChatsStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
