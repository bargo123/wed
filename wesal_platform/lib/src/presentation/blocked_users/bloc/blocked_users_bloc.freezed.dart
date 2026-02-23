// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'blocked_users_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BlockedUsersEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BlockedUsersEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BlockedUsersEvent()';
}


}

/// @nodoc
class $BlockedUsersEventCopyWith<$Res>  {
$BlockedUsersEventCopyWith(BlockedUsersEvent _, $Res Function(BlockedUsersEvent) __);
}


/// Adds pattern-matching-related methods to [BlockedUsersEvent].
extension BlockedUsersEventPatterns on BlockedUsersEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadBlockedUsers value)?  loadBlockedUsers,TResult Function( _UnblockUser value)?  unblockUser,TResult Function( _RefreshBlockedUsers value)?  refreshBlockedUsers,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadBlockedUsers() when loadBlockedUsers != null:
return loadBlockedUsers(_that);case _UnblockUser() when unblockUser != null:
return unblockUser(_that);case _RefreshBlockedUsers() when refreshBlockedUsers != null:
return refreshBlockedUsers(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadBlockedUsers value)  loadBlockedUsers,required TResult Function( _UnblockUser value)  unblockUser,required TResult Function( _RefreshBlockedUsers value)  refreshBlockedUsers,}){
final _that = this;
switch (_that) {
case _LoadBlockedUsers():
return loadBlockedUsers(_that);case _UnblockUser():
return unblockUser(_that);case _RefreshBlockedUsers():
return refreshBlockedUsers(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadBlockedUsers value)?  loadBlockedUsers,TResult? Function( _UnblockUser value)?  unblockUser,TResult? Function( _RefreshBlockedUsers value)?  refreshBlockedUsers,}){
final _that = this;
switch (_that) {
case _LoadBlockedUsers() when loadBlockedUsers != null:
return loadBlockedUsers(_that);case _UnblockUser() when unblockUser != null:
return unblockUser(_that);case _RefreshBlockedUsers() when refreshBlockedUsers != null:
return refreshBlockedUsers(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadBlockedUsers,TResult Function( String userId)?  unblockUser,TResult Function()?  refreshBlockedUsers,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadBlockedUsers() when loadBlockedUsers != null:
return loadBlockedUsers();case _UnblockUser() when unblockUser != null:
return unblockUser(_that.userId);case _RefreshBlockedUsers() when refreshBlockedUsers != null:
return refreshBlockedUsers();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadBlockedUsers,required TResult Function( String userId)  unblockUser,required TResult Function()  refreshBlockedUsers,}) {final _that = this;
switch (_that) {
case _LoadBlockedUsers():
return loadBlockedUsers();case _UnblockUser():
return unblockUser(_that.userId);case _RefreshBlockedUsers():
return refreshBlockedUsers();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadBlockedUsers,TResult? Function( String userId)?  unblockUser,TResult? Function()?  refreshBlockedUsers,}) {final _that = this;
switch (_that) {
case _LoadBlockedUsers() when loadBlockedUsers != null:
return loadBlockedUsers();case _UnblockUser() when unblockUser != null:
return unblockUser(_that.userId);case _RefreshBlockedUsers() when refreshBlockedUsers != null:
return refreshBlockedUsers();case _:
  return null;

}
}

}

/// @nodoc


class _LoadBlockedUsers implements BlockedUsersEvent {
  const _LoadBlockedUsers();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadBlockedUsers);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BlockedUsersEvent.loadBlockedUsers()';
}


}




/// @nodoc


class _UnblockUser implements BlockedUsersEvent {
  const _UnblockUser(this.userId);
  

 final  String userId;

/// Create a copy of BlockedUsersEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnblockUserCopyWith<_UnblockUser> get copyWith => __$UnblockUserCopyWithImpl<_UnblockUser>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnblockUser&&(identical(other.userId, userId) || other.userId == userId));
}


@override
int get hashCode => Object.hash(runtimeType,userId);

@override
String toString() {
  return 'BlockedUsersEvent.unblockUser(userId: $userId)';
}


}

/// @nodoc
abstract mixin class _$UnblockUserCopyWith<$Res> implements $BlockedUsersEventCopyWith<$Res> {
  factory _$UnblockUserCopyWith(_UnblockUser value, $Res Function(_UnblockUser) _then) = __$UnblockUserCopyWithImpl;
@useResult
$Res call({
 String userId
});




}
/// @nodoc
class __$UnblockUserCopyWithImpl<$Res>
    implements _$UnblockUserCopyWith<$Res> {
  __$UnblockUserCopyWithImpl(this._self, this._then);

  final _UnblockUser _self;
  final $Res Function(_UnblockUser) _then;

/// Create a copy of BlockedUsersEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userId = null,}) {
  return _then(_UnblockUser(
null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _RefreshBlockedUsers implements BlockedUsersEvent {
  const _RefreshBlockedUsers();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefreshBlockedUsers);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BlockedUsersEvent.refreshBlockedUsers()';
}


}




/// @nodoc
mixin _$BlockedUsersState {

 List<UserInfoModel> get blockedUsers; BlockedUsersProcessState get processState;
/// Create a copy of BlockedUsersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BlockedUsersStateCopyWith<BlockedUsersState> get copyWith => _$BlockedUsersStateCopyWithImpl<BlockedUsersState>(this as BlockedUsersState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BlockedUsersState&&const DeepCollectionEquality().equals(other.blockedUsers, blockedUsers)&&(identical(other.processState, processState) || other.processState == processState));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(blockedUsers),processState);

@override
String toString() {
  return 'BlockedUsersState(blockedUsers: $blockedUsers, processState: $processState)';
}


}

/// @nodoc
abstract mixin class $BlockedUsersStateCopyWith<$Res>  {
  factory $BlockedUsersStateCopyWith(BlockedUsersState value, $Res Function(BlockedUsersState) _then) = _$BlockedUsersStateCopyWithImpl;
@useResult
$Res call({
 List<UserInfoModel> blockedUsers, BlockedUsersProcessState processState
});


$BlockedUsersProcessStateCopyWith<$Res> get processState;

}
/// @nodoc
class _$BlockedUsersStateCopyWithImpl<$Res>
    implements $BlockedUsersStateCopyWith<$Res> {
  _$BlockedUsersStateCopyWithImpl(this._self, this._then);

  final BlockedUsersState _self;
  final $Res Function(BlockedUsersState) _then;

/// Create a copy of BlockedUsersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? blockedUsers = null,Object? processState = null,}) {
  return _then(_self.copyWith(
blockedUsers: null == blockedUsers ? _self.blockedUsers : blockedUsers // ignore: cast_nullable_to_non_nullable
as List<UserInfoModel>,processState: null == processState ? _self.processState : processState // ignore: cast_nullable_to_non_nullable
as BlockedUsersProcessState,
  ));
}
/// Create a copy of BlockedUsersState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BlockedUsersProcessStateCopyWith<$Res> get processState {
  
  return $BlockedUsersProcessStateCopyWith<$Res>(_self.processState, (value) {
    return _then(_self.copyWith(processState: value));
  });
}
}


/// Adds pattern-matching-related methods to [BlockedUsersState].
extension BlockedUsersStatePatterns on BlockedUsersState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BlockedUsersState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BlockedUsersState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BlockedUsersState value)  $default,){
final _that = this;
switch (_that) {
case _BlockedUsersState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BlockedUsersState value)?  $default,){
final _that = this;
switch (_that) {
case _BlockedUsersState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<UserInfoModel> blockedUsers,  BlockedUsersProcessState processState)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BlockedUsersState() when $default != null:
return $default(_that.blockedUsers,_that.processState);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<UserInfoModel> blockedUsers,  BlockedUsersProcessState processState)  $default,) {final _that = this;
switch (_that) {
case _BlockedUsersState():
return $default(_that.blockedUsers,_that.processState);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<UserInfoModel> blockedUsers,  BlockedUsersProcessState processState)?  $default,) {final _that = this;
switch (_that) {
case _BlockedUsersState() when $default != null:
return $default(_that.blockedUsers,_that.processState);case _:
  return null;

}
}

}

/// @nodoc


class _BlockedUsersState implements BlockedUsersState {
  const _BlockedUsersState({final  List<UserInfoModel> blockedUsers = const [], this.processState = const BlockedUsersProcessState.loading()}): _blockedUsers = blockedUsers;
  

 final  List<UserInfoModel> _blockedUsers;
@override@JsonKey() List<UserInfoModel> get blockedUsers {
  if (_blockedUsers is EqualUnmodifiableListView) return _blockedUsers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_blockedUsers);
}

@override@JsonKey() final  BlockedUsersProcessState processState;

/// Create a copy of BlockedUsersState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BlockedUsersStateCopyWith<_BlockedUsersState> get copyWith => __$BlockedUsersStateCopyWithImpl<_BlockedUsersState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BlockedUsersState&&const DeepCollectionEquality().equals(other._blockedUsers, _blockedUsers)&&(identical(other.processState, processState) || other.processState == processState));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_blockedUsers),processState);

@override
String toString() {
  return 'BlockedUsersState(blockedUsers: $blockedUsers, processState: $processState)';
}


}

/// @nodoc
abstract mixin class _$BlockedUsersStateCopyWith<$Res> implements $BlockedUsersStateCopyWith<$Res> {
  factory _$BlockedUsersStateCopyWith(_BlockedUsersState value, $Res Function(_BlockedUsersState) _then) = __$BlockedUsersStateCopyWithImpl;
@override @useResult
$Res call({
 List<UserInfoModel> blockedUsers, BlockedUsersProcessState processState
});


@override $BlockedUsersProcessStateCopyWith<$Res> get processState;

}
/// @nodoc
class __$BlockedUsersStateCopyWithImpl<$Res>
    implements _$BlockedUsersStateCopyWith<$Res> {
  __$BlockedUsersStateCopyWithImpl(this._self, this._then);

  final _BlockedUsersState _self;
  final $Res Function(_BlockedUsersState) _then;

/// Create a copy of BlockedUsersState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? blockedUsers = null,Object? processState = null,}) {
  return _then(_BlockedUsersState(
blockedUsers: null == blockedUsers ? _self._blockedUsers : blockedUsers // ignore: cast_nullable_to_non_nullable
as List<UserInfoModel>,processState: null == processState ? _self.processState : processState // ignore: cast_nullable_to_non_nullable
as BlockedUsersProcessState,
  ));
}

/// Create a copy of BlockedUsersState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BlockedUsersProcessStateCopyWith<$Res> get processState {
  
  return $BlockedUsersProcessStateCopyWith<$Res>(_self.processState, (value) {
    return _then(_self.copyWith(processState: value));
  });
}
}

/// @nodoc
mixin _$BlockedUsersProcessState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BlockedUsersProcessState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BlockedUsersProcessState()';
}


}

/// @nodoc
class $BlockedUsersProcessStateCopyWith<$Res>  {
$BlockedUsersProcessStateCopyWith(BlockedUsersProcessState _, $Res Function(BlockedUsersProcessState) __);
}


/// Adds pattern-matching-related methods to [BlockedUsersProcessState].
extension BlockedUsersProcessStatePatterns on BlockedUsersProcessState {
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


class _Loading implements BlockedUsersProcessState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BlockedUsersProcessState.loading()';
}


}




/// @nodoc


class _Success implements BlockedUsersProcessState {
  const _Success();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Success);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BlockedUsersProcessState.success()';
}


}




/// @nodoc


class _Empty implements BlockedUsersProcessState {
  const _Empty();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Empty);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BlockedUsersProcessState.empty()';
}


}




/// @nodoc


class _Error implements BlockedUsersProcessState {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of BlockedUsersProcessState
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
  return 'BlockedUsersProcessState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $BlockedUsersProcessStateCopyWith<$Res> {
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

/// Create a copy of BlockedUsersProcessState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
