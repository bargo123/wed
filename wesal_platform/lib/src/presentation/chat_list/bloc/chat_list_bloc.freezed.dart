// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_list_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChatListEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatListEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatListEvent()';
}


}

/// @nodoc
class $ChatListEventCopyWith<$Res>  {
$ChatListEventCopyWith(ChatListEvent _, $Res Function(ChatListEvent) __);
}


/// Adds pattern-matching-related methods to [ChatListEvent].
extension ChatListEventPatterns on ChatListEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadChats value)?  loadChats,TResult Function( _LoadExistingChats value)?  loadExistingChats,TResult Function( _DeleteChat value)?  deleteChat,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadChats() when loadChats != null:
return loadChats(_that);case _LoadExistingChats() when loadExistingChats != null:
return loadExistingChats(_that);case _DeleteChat() when deleteChat != null:
return deleteChat(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadChats value)  loadChats,required TResult Function( _LoadExistingChats value)  loadExistingChats,required TResult Function( _DeleteChat value)  deleteChat,}){
final _that = this;
switch (_that) {
case _LoadChats():
return loadChats(_that);case _LoadExistingChats():
return loadExistingChats(_that);case _DeleteChat():
return deleteChat(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadChats value)?  loadChats,TResult? Function( _LoadExistingChats value)?  loadExistingChats,TResult? Function( _DeleteChat value)?  deleteChat,}){
final _that = this;
switch (_that) {
case _LoadChats() when loadChats != null:
return loadChats(_that);case _LoadExistingChats() when loadExistingChats != null:
return loadExistingChats(_that);case _DeleteChat() when deleteChat != null:
return deleteChat(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Map<String, UserInfoModel> chats)?  loadChats,TResult Function()?  loadExistingChats,TResult Function( String chatUserId)?  deleteChat,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadChats() when loadChats != null:
return loadChats(_that.chats);case _LoadExistingChats() when loadExistingChats != null:
return loadExistingChats();case _DeleteChat() when deleteChat != null:
return deleteChat(_that.chatUserId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Map<String, UserInfoModel> chats)  loadChats,required TResult Function()  loadExistingChats,required TResult Function( String chatUserId)  deleteChat,}) {final _that = this;
switch (_that) {
case _LoadChats():
return loadChats(_that.chats);case _LoadExistingChats():
return loadExistingChats();case _DeleteChat():
return deleteChat(_that.chatUserId);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Map<String, UserInfoModel> chats)?  loadChats,TResult? Function()?  loadExistingChats,TResult? Function( String chatUserId)?  deleteChat,}) {final _that = this;
switch (_that) {
case _LoadChats() when loadChats != null:
return loadChats(_that.chats);case _LoadExistingChats() when loadExistingChats != null:
return loadExistingChats();case _DeleteChat() when deleteChat != null:
return deleteChat(_that.chatUserId);case _:
  return null;

}
}

}

/// @nodoc


class _LoadChats implements ChatListEvent {
  const _LoadChats(final  Map<String, UserInfoModel> chats): _chats = chats;
  

 final  Map<String, UserInfoModel> _chats;
 Map<String, UserInfoModel> get chats {
  if (_chats is EqualUnmodifiableMapView) return _chats;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_chats);
}


/// Create a copy of ChatListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadChatsCopyWith<_LoadChats> get copyWith => __$LoadChatsCopyWithImpl<_LoadChats>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadChats&&const DeepCollectionEquality().equals(other._chats, _chats));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_chats));

@override
String toString() {
  return 'ChatListEvent.loadChats(chats: $chats)';
}


}

/// @nodoc
abstract mixin class _$LoadChatsCopyWith<$Res> implements $ChatListEventCopyWith<$Res> {
  factory _$LoadChatsCopyWith(_LoadChats value, $Res Function(_LoadChats) _then) = __$LoadChatsCopyWithImpl;
@useResult
$Res call({
 Map<String, UserInfoModel> chats
});




}
/// @nodoc
class __$LoadChatsCopyWithImpl<$Res>
    implements _$LoadChatsCopyWith<$Res> {
  __$LoadChatsCopyWithImpl(this._self, this._then);

  final _LoadChats _self;
  final $Res Function(_LoadChats) _then;

/// Create a copy of ChatListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chats = null,}) {
  return _then(_LoadChats(
null == chats ? _self._chats : chats // ignore: cast_nullable_to_non_nullable
as Map<String, UserInfoModel>,
  ));
}


}

/// @nodoc


class _LoadExistingChats implements ChatListEvent {
  const _LoadExistingChats();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadExistingChats);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatListEvent.loadExistingChats()';
}


}




/// @nodoc


class _DeleteChat implements ChatListEvent {
  const _DeleteChat(this.chatUserId);
  

 final  String chatUserId;

/// Create a copy of ChatListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteChatCopyWith<_DeleteChat> get copyWith => __$DeleteChatCopyWithImpl<_DeleteChat>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteChat&&(identical(other.chatUserId, chatUserId) || other.chatUserId == chatUserId));
}


@override
int get hashCode => Object.hash(runtimeType,chatUserId);

@override
String toString() {
  return 'ChatListEvent.deleteChat(chatUserId: $chatUserId)';
}


}

/// @nodoc
abstract mixin class _$DeleteChatCopyWith<$Res> implements $ChatListEventCopyWith<$Res> {
  factory _$DeleteChatCopyWith(_DeleteChat value, $Res Function(_DeleteChat) _then) = __$DeleteChatCopyWithImpl;
@useResult
$Res call({
 String chatUserId
});




}
/// @nodoc
class __$DeleteChatCopyWithImpl<$Res>
    implements _$DeleteChatCopyWith<$Res> {
  __$DeleteChatCopyWithImpl(this._self, this._then);

  final _DeleteChat _self;
  final $Res Function(_DeleteChat) _then;

/// Create a copy of ChatListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chatUserId = null,}) {
  return _then(_DeleteChat(
null == chatUserId ? _self.chatUserId : chatUserId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$ChatListState {

 Map<String, UserInfoModel> get chats; ChatListProcessState get processState;
/// Create a copy of ChatListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatListStateCopyWith<ChatListState> get copyWith => _$ChatListStateCopyWithImpl<ChatListState>(this as ChatListState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatListState&&const DeepCollectionEquality().equals(other.chats, chats)&&(identical(other.processState, processState) || other.processState == processState));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(chats),processState);

@override
String toString() {
  return 'ChatListState(chats: $chats, processState: $processState)';
}


}

/// @nodoc
abstract mixin class $ChatListStateCopyWith<$Res>  {
  factory $ChatListStateCopyWith(ChatListState value, $Res Function(ChatListState) _then) = _$ChatListStateCopyWithImpl;
@useResult
$Res call({
 Map<String, UserInfoModel> chats, ChatListProcessState processState
});


$ChatListProcessStateCopyWith<$Res> get processState;

}
/// @nodoc
class _$ChatListStateCopyWithImpl<$Res>
    implements $ChatListStateCopyWith<$Res> {
  _$ChatListStateCopyWithImpl(this._self, this._then);

  final ChatListState _self;
  final $Res Function(ChatListState) _then;

/// Create a copy of ChatListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chats = null,Object? processState = null,}) {
  return _then(_self.copyWith(
chats: null == chats ? _self.chats : chats // ignore: cast_nullable_to_non_nullable
as Map<String, UserInfoModel>,processState: null == processState ? _self.processState : processState // ignore: cast_nullable_to_non_nullable
as ChatListProcessState,
  ));
}
/// Create a copy of ChatListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChatListProcessStateCopyWith<$Res> get processState {
  
  return $ChatListProcessStateCopyWith<$Res>(_self.processState, (value) {
    return _then(_self.copyWith(processState: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChatListState].
extension ChatListStatePatterns on ChatListState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatListState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatListState value)  $default,){
final _that = this;
switch (_that) {
case _ChatListState():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatListState value)?  $default,){
final _that = this;
switch (_that) {
case _ChatListState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, UserInfoModel> chats,  ChatListProcessState processState)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatListState() when $default != null:
return $default(_that.chats,_that.processState);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, UserInfoModel> chats,  ChatListProcessState processState)  $default,) {final _that = this;
switch (_that) {
case _ChatListState():
return $default(_that.chats,_that.processState);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, UserInfoModel> chats,  ChatListProcessState processState)?  $default,) {final _that = this;
switch (_that) {
case _ChatListState() when $default != null:
return $default(_that.chats,_that.processState);case _:
  return null;

}
}

}

/// @nodoc


class _ChatListState implements ChatListState {
  const _ChatListState({final  Map<String, UserInfoModel> chats = const {}, this.processState = const ChatListProcessState.empty()}): _chats = chats;
  

 final  Map<String, UserInfoModel> _chats;
@override@JsonKey() Map<String, UserInfoModel> get chats {
  if (_chats is EqualUnmodifiableMapView) return _chats;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_chats);
}

@override@JsonKey() final  ChatListProcessState processState;

/// Create a copy of ChatListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatListStateCopyWith<_ChatListState> get copyWith => __$ChatListStateCopyWithImpl<_ChatListState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatListState&&const DeepCollectionEquality().equals(other._chats, _chats)&&(identical(other.processState, processState) || other.processState == processState));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_chats),processState);

@override
String toString() {
  return 'ChatListState(chats: $chats, processState: $processState)';
}


}

/// @nodoc
abstract mixin class _$ChatListStateCopyWith<$Res> implements $ChatListStateCopyWith<$Res> {
  factory _$ChatListStateCopyWith(_ChatListState value, $Res Function(_ChatListState) _then) = __$ChatListStateCopyWithImpl;
@override @useResult
$Res call({
 Map<String, UserInfoModel> chats, ChatListProcessState processState
});


@override $ChatListProcessStateCopyWith<$Res> get processState;

}
/// @nodoc
class __$ChatListStateCopyWithImpl<$Res>
    implements _$ChatListStateCopyWith<$Res> {
  __$ChatListStateCopyWithImpl(this._self, this._then);

  final _ChatListState _self;
  final $Res Function(_ChatListState) _then;

/// Create a copy of ChatListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chats = null,Object? processState = null,}) {
  return _then(_ChatListState(
chats: null == chats ? _self._chats : chats // ignore: cast_nullable_to_non_nullable
as Map<String, UserInfoModel>,processState: null == processState ? _self.processState : processState // ignore: cast_nullable_to_non_nullable
as ChatListProcessState,
  ));
}

/// Create a copy of ChatListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChatListProcessStateCopyWith<$Res> get processState {
  
  return $ChatListProcessStateCopyWith<$Res>(_self.processState, (value) {
    return _then(_self.copyWith(processState: value));
  });
}
}

/// @nodoc
mixin _$ChatListProcessState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatListProcessState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatListProcessState()';
}


}

/// @nodoc
class $ChatListProcessStateCopyWith<$Res>  {
$ChatListProcessStateCopyWith(ChatListProcessState _, $Res Function(ChatListProcessState) __);
}


/// Adds pattern-matching-related methods to [ChatListProcessState].
extension ChatListProcessStatePatterns on ChatListProcessState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Loading value)?  loading,TResult Function( _Success value)?  success,TResult Function( _Empty value)?  empty,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading(_that);case _Success() when success != null:
return success(_that);case _Empty() when empty != null:
return empty(_that);case _Error() when error != null:
return error(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Loading value)  loading,required TResult Function( _Success value)  success,required TResult Function( _Empty value)  empty,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Loading():
return loading(_that);case _Success():
return success(_that);case _Empty():
return empty(_that);case _Error():
return error(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Loading value)?  loading,TResult? Function( _Success value)?  success,TResult? Function( _Empty value)?  empty,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading(_that);case _Success() when success != null:
return success(_that);case _Empty() when empty != null:
return empty(_that);case _Error() when error != null:
return error(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function()?  success,TResult Function()?  empty,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading();case _Success() when success != null:
return success();case _Empty() when empty != null:
return empty();case _Error() when error != null:
return error(_that.message);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function()  success,required TResult Function()  empty,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _Loading():
return loading();case _Success():
return success();case _Empty():
return empty();case _Error():
return error(_that.message);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function()?  success,TResult? Function()?  empty,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading();case _Success() when success != null:
return success();case _Empty() when empty != null:
return empty();case _Error() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Loading implements ChatListProcessState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatListProcessState.loading()';
}


}




/// @nodoc


class _Success implements ChatListProcessState {
  const _Success();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Success);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatListProcessState.success()';
}


}




/// @nodoc


class _Empty implements ChatListProcessState {
  const _Empty();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Empty);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatListProcessState.empty()';
}


}




/// @nodoc


class _Error implements ChatListProcessState {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of ChatListProcessState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ChatListProcessState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $ChatListProcessStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of ChatListProcessState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
