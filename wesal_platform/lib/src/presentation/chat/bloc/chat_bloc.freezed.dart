// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChatEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatEvent()';
}


}

/// @nodoc
class $ChatEventCopyWith<$Res>  {
$ChatEventCopyWith(ChatEvent _, $Res Function(ChatEvent) __);
}


/// Adds pattern-matching-related methods to [ChatEvent].
extension ChatEventPatterns on ChatEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadMessages value)?  loadMessages,TResult Function( _SendMessage value)?  sendMessage,TResult Function( _SendImageMessage value)?  sendImageMessage,TResult Function( _SendAudioMessage value)?  sendAudioMessage,TResult Function( _PickAndUploadImage value)?  pickAndUploadImage,TResult Function( _StartRecording value)?  startRecording,TResult Function( _StopRecording value)?  stopRecording,TResult Function( _CancelRecording value)?  cancelRecording,TResult Function( _MessagesUpdated value)?  messagesUpdated,TResult Function( _ClearMessages value)?  clearMessages,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadMessages() when loadMessages != null:
return loadMessages(_that);case _SendMessage() when sendMessage != null:
return sendMessage(_that);case _SendImageMessage() when sendImageMessage != null:
return sendImageMessage(_that);case _SendAudioMessage() when sendAudioMessage != null:
return sendAudioMessage(_that);case _PickAndUploadImage() when pickAndUploadImage != null:
return pickAndUploadImage(_that);case _StartRecording() when startRecording != null:
return startRecording(_that);case _StopRecording() when stopRecording != null:
return stopRecording(_that);case _CancelRecording() when cancelRecording != null:
return cancelRecording(_that);case _MessagesUpdated() when messagesUpdated != null:
return messagesUpdated(_that);case _ClearMessages() when clearMessages != null:
return clearMessages(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadMessages value)  loadMessages,required TResult Function( _SendMessage value)  sendMessage,required TResult Function( _SendImageMessage value)  sendImageMessage,required TResult Function( _SendAudioMessage value)  sendAudioMessage,required TResult Function( _PickAndUploadImage value)  pickAndUploadImage,required TResult Function( _StartRecording value)  startRecording,required TResult Function( _StopRecording value)  stopRecording,required TResult Function( _CancelRecording value)  cancelRecording,required TResult Function( _MessagesUpdated value)  messagesUpdated,required TResult Function( _ClearMessages value)  clearMessages,}){
final _that = this;
switch (_that) {
case _LoadMessages():
return loadMessages(_that);case _SendMessage():
return sendMessage(_that);case _SendImageMessage():
return sendImageMessage(_that);case _SendAudioMessage():
return sendAudioMessage(_that);case _PickAndUploadImage():
return pickAndUploadImage(_that);case _StartRecording():
return startRecording(_that);case _StopRecording():
return stopRecording(_that);case _CancelRecording():
return cancelRecording(_that);case _MessagesUpdated():
return messagesUpdated(_that);case _ClearMessages():
return clearMessages(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadMessages value)?  loadMessages,TResult? Function( _SendMessage value)?  sendMessage,TResult? Function( _SendImageMessage value)?  sendImageMessage,TResult? Function( _SendAudioMessage value)?  sendAudioMessage,TResult? Function( _PickAndUploadImage value)?  pickAndUploadImage,TResult? Function( _StartRecording value)?  startRecording,TResult? Function( _StopRecording value)?  stopRecording,TResult? Function( _CancelRecording value)?  cancelRecording,TResult? Function( _MessagesUpdated value)?  messagesUpdated,TResult? Function( _ClearMessages value)?  clearMessages,}){
final _that = this;
switch (_that) {
case _LoadMessages() when loadMessages != null:
return loadMessages(_that);case _SendMessage() when sendMessage != null:
return sendMessage(_that);case _SendImageMessage() when sendImageMessage != null:
return sendImageMessage(_that);case _SendAudioMessage() when sendAudioMessage != null:
return sendAudioMessage(_that);case _PickAndUploadImage() when pickAndUploadImage != null:
return pickAndUploadImage(_that);case _StartRecording() when startRecording != null:
return startRecording(_that);case _StopRecording() when stopRecording != null:
return stopRecording(_that);case _CancelRecording() when cancelRecording != null:
return cancelRecording(_that);case _MessagesUpdated() when messagesUpdated != null:
return messagesUpdated(_that);case _ClearMessages() when clearMessages != null:
return clearMessages(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String userId,   Function() onMessagesLoaded)?  loadMessages,TResult Function( String senderId,  String receiverId,  String message)?  sendMessage,TResult Function( String senderId,  String receiverId,  String imageUrl,  String? caption)?  sendImageMessage,TResult Function( String senderId,  String receiverId,  String audioUrl)?  sendAudioMessage,TResult Function( String senderId,  String receiverId,  String? caption)?  pickAndUploadImage,TResult Function()?  startRecording,TResult Function( String senderId,  String receiverId)?  stopRecording,TResult Function()?  cancelRecording,TResult Function( List<MessageModel> messages,   Function() onMessagesUpdated)?  messagesUpdated,TResult Function()?  clearMessages,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadMessages() when loadMessages != null:
return loadMessages(_that.userId,_that.onMessagesLoaded);case _SendMessage() when sendMessage != null:
return sendMessage(_that.senderId,_that.receiverId,_that.message);case _SendImageMessage() when sendImageMessage != null:
return sendImageMessage(_that.senderId,_that.receiverId,_that.imageUrl,_that.caption);case _SendAudioMessage() when sendAudioMessage != null:
return sendAudioMessage(_that.senderId,_that.receiverId,_that.audioUrl);case _PickAndUploadImage() when pickAndUploadImage != null:
return pickAndUploadImage(_that.senderId,_that.receiverId,_that.caption);case _StartRecording() when startRecording != null:
return startRecording();case _StopRecording() when stopRecording != null:
return stopRecording(_that.senderId,_that.receiverId);case _CancelRecording() when cancelRecording != null:
return cancelRecording();case _MessagesUpdated() when messagesUpdated != null:
return messagesUpdated(_that.messages,_that.onMessagesUpdated);case _ClearMessages() when clearMessages != null:
return clearMessages();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String userId,   Function() onMessagesLoaded)  loadMessages,required TResult Function( String senderId,  String receiverId,  String message)  sendMessage,required TResult Function( String senderId,  String receiverId,  String imageUrl,  String? caption)  sendImageMessage,required TResult Function( String senderId,  String receiverId,  String audioUrl)  sendAudioMessage,required TResult Function( String senderId,  String receiverId,  String? caption)  pickAndUploadImage,required TResult Function()  startRecording,required TResult Function( String senderId,  String receiverId)  stopRecording,required TResult Function()  cancelRecording,required TResult Function( List<MessageModel> messages,   Function() onMessagesUpdated)  messagesUpdated,required TResult Function()  clearMessages,}) {final _that = this;
switch (_that) {
case _LoadMessages():
return loadMessages(_that.userId,_that.onMessagesLoaded);case _SendMessage():
return sendMessage(_that.senderId,_that.receiverId,_that.message);case _SendImageMessage():
return sendImageMessage(_that.senderId,_that.receiverId,_that.imageUrl,_that.caption);case _SendAudioMessage():
return sendAudioMessage(_that.senderId,_that.receiverId,_that.audioUrl);case _PickAndUploadImage():
return pickAndUploadImage(_that.senderId,_that.receiverId,_that.caption);case _StartRecording():
return startRecording();case _StopRecording():
return stopRecording(_that.senderId,_that.receiverId);case _CancelRecording():
return cancelRecording();case _MessagesUpdated():
return messagesUpdated(_that.messages,_that.onMessagesUpdated);case _ClearMessages():
return clearMessages();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String userId,   Function() onMessagesLoaded)?  loadMessages,TResult? Function( String senderId,  String receiverId,  String message)?  sendMessage,TResult? Function( String senderId,  String receiverId,  String imageUrl,  String? caption)?  sendImageMessage,TResult? Function( String senderId,  String receiverId,  String audioUrl)?  sendAudioMessage,TResult? Function( String senderId,  String receiverId,  String? caption)?  pickAndUploadImage,TResult? Function()?  startRecording,TResult? Function( String senderId,  String receiverId)?  stopRecording,TResult? Function()?  cancelRecording,TResult? Function( List<MessageModel> messages,   Function() onMessagesUpdated)?  messagesUpdated,TResult? Function()?  clearMessages,}) {final _that = this;
switch (_that) {
case _LoadMessages() when loadMessages != null:
return loadMessages(_that.userId,_that.onMessagesLoaded);case _SendMessage() when sendMessage != null:
return sendMessage(_that.senderId,_that.receiverId,_that.message);case _SendImageMessage() when sendImageMessage != null:
return sendImageMessage(_that.senderId,_that.receiverId,_that.imageUrl,_that.caption);case _SendAudioMessage() when sendAudioMessage != null:
return sendAudioMessage(_that.senderId,_that.receiverId,_that.audioUrl);case _PickAndUploadImage() when pickAndUploadImage != null:
return pickAndUploadImage(_that.senderId,_that.receiverId,_that.caption);case _StartRecording() when startRecording != null:
return startRecording();case _StopRecording() when stopRecording != null:
return stopRecording(_that.senderId,_that.receiverId);case _CancelRecording() when cancelRecording != null:
return cancelRecording();case _MessagesUpdated() when messagesUpdated != null:
return messagesUpdated(_that.messages,_that.onMessagesUpdated);case _ClearMessages() when clearMessages != null:
return clearMessages();case _:
  return null;

}
}

}

/// @nodoc


class _LoadMessages implements ChatEvent {
  const _LoadMessages(this.userId, this.onMessagesLoaded);
  

 final  String userId;
 final   Function() onMessagesLoaded;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadMessagesCopyWith<_LoadMessages> get copyWith => __$LoadMessagesCopyWithImpl<_LoadMessages>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadMessages&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.onMessagesLoaded, onMessagesLoaded) || other.onMessagesLoaded == onMessagesLoaded));
}


@override
int get hashCode => Object.hash(runtimeType,userId,onMessagesLoaded);

@override
String toString() {
  return 'ChatEvent.loadMessages(userId: $userId, onMessagesLoaded: $onMessagesLoaded)';
}


}

/// @nodoc
abstract mixin class _$LoadMessagesCopyWith<$Res> implements $ChatEventCopyWith<$Res> {
  factory _$LoadMessagesCopyWith(_LoadMessages value, $Res Function(_LoadMessages) _then) = __$LoadMessagesCopyWithImpl;
@useResult
$Res call({
 String userId,  Function() onMessagesLoaded
});




}
/// @nodoc
class __$LoadMessagesCopyWithImpl<$Res>
    implements _$LoadMessagesCopyWith<$Res> {
  __$LoadMessagesCopyWithImpl(this._self, this._then);

  final _LoadMessages _self;
  final $Res Function(_LoadMessages) _then;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? onMessagesLoaded = null,}) {
  return _then(_LoadMessages(
null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,null == onMessagesLoaded ? _self.onMessagesLoaded : onMessagesLoaded // ignore: cast_nullable_to_non_nullable
as  Function(),
  ));
}


}

/// @nodoc


class _SendMessage implements ChatEvent {
  const _SendMessage(this.senderId, this.receiverId, this.message);
  

 final  String senderId;
 final  String receiverId;
 final  String message;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SendMessageCopyWith<_SendMessage> get copyWith => __$SendMessageCopyWithImpl<_SendMessage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SendMessage&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.receiverId, receiverId) || other.receiverId == receiverId)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,senderId,receiverId,message);

@override
String toString() {
  return 'ChatEvent.sendMessage(senderId: $senderId, receiverId: $receiverId, message: $message)';
}


}

/// @nodoc
abstract mixin class _$SendMessageCopyWith<$Res> implements $ChatEventCopyWith<$Res> {
  factory _$SendMessageCopyWith(_SendMessage value, $Res Function(_SendMessage) _then) = __$SendMessageCopyWithImpl;
@useResult
$Res call({
 String senderId, String receiverId, String message
});




}
/// @nodoc
class __$SendMessageCopyWithImpl<$Res>
    implements _$SendMessageCopyWith<$Res> {
  __$SendMessageCopyWithImpl(this._self, this._then);

  final _SendMessage _self;
  final $Res Function(_SendMessage) _then;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? senderId = null,Object? receiverId = null,Object? message = null,}) {
  return _then(_SendMessage(
null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as String,null == receiverId ? _self.receiverId : receiverId // ignore: cast_nullable_to_non_nullable
as String,null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SendImageMessage implements ChatEvent {
  const _SendImageMessage(this.senderId, this.receiverId, this.imageUrl, {this.caption});
  

 final  String senderId;
 final  String receiverId;
 final  String imageUrl;
 final  String? caption;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SendImageMessageCopyWith<_SendImageMessage> get copyWith => __$SendImageMessageCopyWithImpl<_SendImageMessage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SendImageMessage&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.receiverId, receiverId) || other.receiverId == receiverId)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.caption, caption) || other.caption == caption));
}


@override
int get hashCode => Object.hash(runtimeType,senderId,receiverId,imageUrl,caption);

@override
String toString() {
  return 'ChatEvent.sendImageMessage(senderId: $senderId, receiverId: $receiverId, imageUrl: $imageUrl, caption: $caption)';
}


}

/// @nodoc
abstract mixin class _$SendImageMessageCopyWith<$Res> implements $ChatEventCopyWith<$Res> {
  factory _$SendImageMessageCopyWith(_SendImageMessage value, $Res Function(_SendImageMessage) _then) = __$SendImageMessageCopyWithImpl;
@useResult
$Res call({
 String senderId, String receiverId, String imageUrl, String? caption
});




}
/// @nodoc
class __$SendImageMessageCopyWithImpl<$Res>
    implements _$SendImageMessageCopyWith<$Res> {
  __$SendImageMessageCopyWithImpl(this._self, this._then);

  final _SendImageMessage _self;
  final $Res Function(_SendImageMessage) _then;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? senderId = null,Object? receiverId = null,Object? imageUrl = null,Object? caption = freezed,}) {
  return _then(_SendImageMessage(
null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as String,null == receiverId ? _self.receiverId : receiverId // ignore: cast_nullable_to_non_nullable
as String,null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,caption: freezed == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _SendAudioMessage implements ChatEvent {
  const _SendAudioMessage(this.senderId, this.receiverId, this.audioUrl);
  

 final  String senderId;
 final  String receiverId;
 final  String audioUrl;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SendAudioMessageCopyWith<_SendAudioMessage> get copyWith => __$SendAudioMessageCopyWithImpl<_SendAudioMessage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SendAudioMessage&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.receiverId, receiverId) || other.receiverId == receiverId)&&(identical(other.audioUrl, audioUrl) || other.audioUrl == audioUrl));
}


@override
int get hashCode => Object.hash(runtimeType,senderId,receiverId,audioUrl);

@override
String toString() {
  return 'ChatEvent.sendAudioMessage(senderId: $senderId, receiverId: $receiverId, audioUrl: $audioUrl)';
}


}

/// @nodoc
abstract mixin class _$SendAudioMessageCopyWith<$Res> implements $ChatEventCopyWith<$Res> {
  factory _$SendAudioMessageCopyWith(_SendAudioMessage value, $Res Function(_SendAudioMessage) _then) = __$SendAudioMessageCopyWithImpl;
@useResult
$Res call({
 String senderId, String receiverId, String audioUrl
});




}
/// @nodoc
class __$SendAudioMessageCopyWithImpl<$Res>
    implements _$SendAudioMessageCopyWith<$Res> {
  __$SendAudioMessageCopyWithImpl(this._self, this._then);

  final _SendAudioMessage _self;
  final $Res Function(_SendAudioMessage) _then;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? senderId = null,Object? receiverId = null,Object? audioUrl = null,}) {
  return _then(_SendAudioMessage(
null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as String,null == receiverId ? _self.receiverId : receiverId // ignore: cast_nullable_to_non_nullable
as String,null == audioUrl ? _self.audioUrl : audioUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _PickAndUploadImage implements ChatEvent {
  const _PickAndUploadImage(this.senderId, this.receiverId, {this.caption});
  

 final  String senderId;
 final  String receiverId;
 final  String? caption;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PickAndUploadImageCopyWith<_PickAndUploadImage> get copyWith => __$PickAndUploadImageCopyWithImpl<_PickAndUploadImage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PickAndUploadImage&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.receiverId, receiverId) || other.receiverId == receiverId)&&(identical(other.caption, caption) || other.caption == caption));
}


@override
int get hashCode => Object.hash(runtimeType,senderId,receiverId,caption);

@override
String toString() {
  return 'ChatEvent.pickAndUploadImage(senderId: $senderId, receiverId: $receiverId, caption: $caption)';
}


}

/// @nodoc
abstract mixin class _$PickAndUploadImageCopyWith<$Res> implements $ChatEventCopyWith<$Res> {
  factory _$PickAndUploadImageCopyWith(_PickAndUploadImage value, $Res Function(_PickAndUploadImage) _then) = __$PickAndUploadImageCopyWithImpl;
@useResult
$Res call({
 String senderId, String receiverId, String? caption
});




}
/// @nodoc
class __$PickAndUploadImageCopyWithImpl<$Res>
    implements _$PickAndUploadImageCopyWith<$Res> {
  __$PickAndUploadImageCopyWithImpl(this._self, this._then);

  final _PickAndUploadImage _self;
  final $Res Function(_PickAndUploadImage) _then;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? senderId = null,Object? receiverId = null,Object? caption = freezed,}) {
  return _then(_PickAndUploadImage(
null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as String,null == receiverId ? _self.receiverId : receiverId // ignore: cast_nullable_to_non_nullable
as String,caption: freezed == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _StartRecording implements ChatEvent {
  const _StartRecording();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StartRecording);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatEvent.startRecording()';
}


}




/// @nodoc


class _StopRecording implements ChatEvent {
  const _StopRecording(this.senderId, this.receiverId);
  

 final  String senderId;
 final  String receiverId;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StopRecordingCopyWith<_StopRecording> get copyWith => __$StopRecordingCopyWithImpl<_StopRecording>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StopRecording&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.receiverId, receiverId) || other.receiverId == receiverId));
}


@override
int get hashCode => Object.hash(runtimeType,senderId,receiverId);

@override
String toString() {
  return 'ChatEvent.stopRecording(senderId: $senderId, receiverId: $receiverId)';
}


}

/// @nodoc
abstract mixin class _$StopRecordingCopyWith<$Res> implements $ChatEventCopyWith<$Res> {
  factory _$StopRecordingCopyWith(_StopRecording value, $Res Function(_StopRecording) _then) = __$StopRecordingCopyWithImpl;
@useResult
$Res call({
 String senderId, String receiverId
});




}
/// @nodoc
class __$StopRecordingCopyWithImpl<$Res>
    implements _$StopRecordingCopyWith<$Res> {
  __$StopRecordingCopyWithImpl(this._self, this._then);

  final _StopRecording _self;
  final $Res Function(_StopRecording) _then;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? senderId = null,Object? receiverId = null,}) {
  return _then(_StopRecording(
null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as String,null == receiverId ? _self.receiverId : receiverId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _CancelRecording implements ChatEvent {
  const _CancelRecording();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CancelRecording);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatEvent.cancelRecording()';
}


}




/// @nodoc


class _MessagesUpdated implements ChatEvent {
  const _MessagesUpdated(final  List<MessageModel> messages, this.onMessagesUpdated): _messages = messages;
  

 final  List<MessageModel> _messages;
 List<MessageModel> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}

 final   Function() onMessagesUpdated;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MessagesUpdatedCopyWith<_MessagesUpdated> get copyWith => __$MessagesUpdatedCopyWithImpl<_MessagesUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MessagesUpdated&&const DeepCollectionEquality().equals(other._messages, _messages)&&(identical(other.onMessagesUpdated, onMessagesUpdated) || other.onMessagesUpdated == onMessagesUpdated));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_messages),onMessagesUpdated);

@override
String toString() {
  return 'ChatEvent.messagesUpdated(messages: $messages, onMessagesUpdated: $onMessagesUpdated)';
}


}

/// @nodoc
abstract mixin class _$MessagesUpdatedCopyWith<$Res> implements $ChatEventCopyWith<$Res> {
  factory _$MessagesUpdatedCopyWith(_MessagesUpdated value, $Res Function(_MessagesUpdated) _then) = __$MessagesUpdatedCopyWithImpl;
@useResult
$Res call({
 List<MessageModel> messages,  Function() onMessagesUpdated
});




}
/// @nodoc
class __$MessagesUpdatedCopyWithImpl<$Res>
    implements _$MessagesUpdatedCopyWith<$Res> {
  __$MessagesUpdatedCopyWithImpl(this._self, this._then);

  final _MessagesUpdated _self;
  final $Res Function(_MessagesUpdated) _then;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? messages = null,Object? onMessagesUpdated = null,}) {
  return _then(_MessagesUpdated(
null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<MessageModel>,null == onMessagesUpdated ? _self.onMessagesUpdated : onMessagesUpdated // ignore: cast_nullable_to_non_nullable
as  Function(),
  ));
}


}

/// @nodoc


class _ClearMessages implements ChatEvent {
  const _ClearMessages();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearMessages);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatEvent.clearMessages()';
}


}




/// @nodoc
mixin _$ChatState {

 List<MessageModel> get messages; ChatProcessState get processState; bool get isRecording; bool get isUploadingAudio; bool get isUploadingImage;
/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatStateCopyWith<ChatState> get copyWith => _$ChatStateCopyWithImpl<ChatState>(this as ChatState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatState&&const DeepCollectionEquality().equals(other.messages, messages)&&(identical(other.processState, processState) || other.processState == processState)&&(identical(other.isRecording, isRecording) || other.isRecording == isRecording)&&(identical(other.isUploadingAudio, isUploadingAudio) || other.isUploadingAudio == isUploadingAudio)&&(identical(other.isUploadingImage, isUploadingImage) || other.isUploadingImage == isUploadingImage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(messages),processState,isRecording,isUploadingAudio,isUploadingImage);

@override
String toString() {
  return 'ChatState(messages: $messages, processState: $processState, isRecording: $isRecording, isUploadingAudio: $isUploadingAudio, isUploadingImage: $isUploadingImage)';
}


}

/// @nodoc
abstract mixin class $ChatStateCopyWith<$Res>  {
  factory $ChatStateCopyWith(ChatState value, $Res Function(ChatState) _then) = _$ChatStateCopyWithImpl;
@useResult
$Res call({
 List<MessageModel> messages, ChatProcessState processState, bool isRecording, bool isUploadingAudio, bool isUploadingImage
});


$ChatProcessStateCopyWith<$Res> get processState;

}
/// @nodoc
class _$ChatStateCopyWithImpl<$Res>
    implements $ChatStateCopyWith<$Res> {
  _$ChatStateCopyWithImpl(this._self, this._then);

  final ChatState _self;
  final $Res Function(ChatState) _then;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? messages = null,Object? processState = null,Object? isRecording = null,Object? isUploadingAudio = null,Object? isUploadingImage = null,}) {
  return _then(_self.copyWith(
messages: null == messages ? _self.messages : messages // ignore: cast_nullable_to_non_nullable
as List<MessageModel>,processState: null == processState ? _self.processState : processState // ignore: cast_nullable_to_non_nullable
as ChatProcessState,isRecording: null == isRecording ? _self.isRecording : isRecording // ignore: cast_nullable_to_non_nullable
as bool,isUploadingAudio: null == isUploadingAudio ? _self.isUploadingAudio : isUploadingAudio // ignore: cast_nullable_to_non_nullable
as bool,isUploadingImage: null == isUploadingImage ? _self.isUploadingImage : isUploadingImage // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChatProcessStateCopyWith<$Res> get processState {
  
  return $ChatProcessStateCopyWith<$Res>(_self.processState, (value) {
    return _then(_self.copyWith(processState: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChatState].
extension ChatStatePatterns on ChatState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatState value)  $default,){
final _that = this;
switch (_that) {
case _ChatState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatState value)?  $default,){
final _that = this;
switch (_that) {
case _ChatState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<MessageModel> messages,  ChatProcessState processState,  bool isRecording,  bool isUploadingAudio,  bool isUploadingImage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatState() when $default != null:
return $default(_that.messages,_that.processState,_that.isRecording,_that.isUploadingAudio,_that.isUploadingImage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<MessageModel> messages,  ChatProcessState processState,  bool isRecording,  bool isUploadingAudio,  bool isUploadingImage)  $default,) {final _that = this;
switch (_that) {
case _ChatState():
return $default(_that.messages,_that.processState,_that.isRecording,_that.isUploadingAudio,_that.isUploadingImage);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<MessageModel> messages,  ChatProcessState processState,  bool isRecording,  bool isUploadingAudio,  bool isUploadingImage)?  $default,) {final _that = this;
switch (_that) {
case _ChatState() when $default != null:
return $default(_that.messages,_that.processState,_that.isRecording,_that.isUploadingAudio,_that.isUploadingImage);case _:
  return null;

}
}

}

/// @nodoc


class _ChatState implements ChatState {
  const _ChatState({final  List<MessageModel> messages = const [], this.processState = const ChatProcessState.loading(), this.isRecording = false, this.isUploadingAudio = false, this.isUploadingImage = false}): _messages = messages;
  

 final  List<MessageModel> _messages;
@override@JsonKey() List<MessageModel> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}

@override@JsonKey() final  ChatProcessState processState;
@override@JsonKey() final  bool isRecording;
@override@JsonKey() final  bool isUploadingAudio;
@override@JsonKey() final  bool isUploadingImage;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatStateCopyWith<_ChatState> get copyWith => __$ChatStateCopyWithImpl<_ChatState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatState&&const DeepCollectionEquality().equals(other._messages, _messages)&&(identical(other.processState, processState) || other.processState == processState)&&(identical(other.isRecording, isRecording) || other.isRecording == isRecording)&&(identical(other.isUploadingAudio, isUploadingAudio) || other.isUploadingAudio == isUploadingAudio)&&(identical(other.isUploadingImage, isUploadingImage) || other.isUploadingImage == isUploadingImage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_messages),processState,isRecording,isUploadingAudio,isUploadingImage);

@override
String toString() {
  return 'ChatState(messages: $messages, processState: $processState, isRecording: $isRecording, isUploadingAudio: $isUploadingAudio, isUploadingImage: $isUploadingImage)';
}


}

/// @nodoc
abstract mixin class _$ChatStateCopyWith<$Res> implements $ChatStateCopyWith<$Res> {
  factory _$ChatStateCopyWith(_ChatState value, $Res Function(_ChatState) _then) = __$ChatStateCopyWithImpl;
@override @useResult
$Res call({
 List<MessageModel> messages, ChatProcessState processState, bool isRecording, bool isUploadingAudio, bool isUploadingImage
});


@override $ChatProcessStateCopyWith<$Res> get processState;

}
/// @nodoc
class __$ChatStateCopyWithImpl<$Res>
    implements _$ChatStateCopyWith<$Res> {
  __$ChatStateCopyWithImpl(this._self, this._then);

  final _ChatState _self;
  final $Res Function(_ChatState) _then;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? messages = null,Object? processState = null,Object? isRecording = null,Object? isUploadingAudio = null,Object? isUploadingImage = null,}) {
  return _then(_ChatState(
messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<MessageModel>,processState: null == processState ? _self.processState : processState // ignore: cast_nullable_to_non_nullable
as ChatProcessState,isRecording: null == isRecording ? _self.isRecording : isRecording // ignore: cast_nullable_to_non_nullable
as bool,isUploadingAudio: null == isUploadingAudio ? _self.isUploadingAudio : isUploadingAudio // ignore: cast_nullable_to_non_nullable
as bool,isUploadingImage: null == isUploadingImage ? _self.isUploadingImage : isUploadingImage // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChatProcessStateCopyWith<$Res> get processState {
  
  return $ChatProcessStateCopyWith<$Res>(_self.processState, (value) {
    return _then(_self.copyWith(processState: value));
  });
}
}

/// @nodoc
mixin _$ChatProcessState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatProcessState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatProcessState()';
}


}

/// @nodoc
class $ChatProcessStateCopyWith<$Res>  {
$ChatProcessStateCopyWith(ChatProcessState _, $Res Function(ChatProcessState) __);
}


/// Adds pattern-matching-related methods to [ChatProcessState].
extension ChatProcessStatePatterns on ChatProcessState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Loading value)?  loading,TResult Function( _Success value)?  success,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading(_that);case _Success() when success != null:
return success(_that);case _Error() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Loading value)  loading,required TResult Function( _Success value)  success,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Loading():
return loading(_that);case _Success():
return success(_that);case _Error():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Loading value)?  loading,TResult? Function( _Success value)?  success,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading(_that);case _Success() when success != null:
return success(_that);case _Error() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function()?  success,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading();case _Success() when success != null:
return success();case _Error() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function()  success,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _Loading():
return loading();case _Success():
return success();case _Error():
return error(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function()?  success,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading();case _Success() when success != null:
return success();case _Error() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Loading implements ChatProcessState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatProcessState.loading()';
}


}




/// @nodoc


class _Success implements ChatProcessState {
  const _Success();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Success);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatProcessState.success()';
}


}




/// @nodoc


class _Error implements ChatProcessState {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of ChatProcessState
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
  return 'ChatProcessState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $ChatProcessStateCopyWith<$Res> {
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

/// Create a copy of ChatProcessState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
