// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LoginEvent {

 void Function() get onDismissLoadingToast;
/// Create a copy of LoginEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginEventCopyWith<LoginEvent> get copyWith => _$LoginEventCopyWithImpl<LoginEvent>(this as LoginEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginEvent&&(identical(other.onDismissLoadingToast, onDismissLoadingToast) || other.onDismissLoadingToast == onDismissLoadingToast));
}


@override
int get hashCode => Object.hash(runtimeType,onDismissLoadingToast);

@override
String toString() {
  return 'LoginEvent(onDismissLoadingToast: $onDismissLoadingToast)';
}


}

/// @nodoc
abstract mixin class $LoginEventCopyWith<$Res>  {
  factory $LoginEventCopyWith(LoginEvent value, $Res Function(LoginEvent) _then) = _$LoginEventCopyWithImpl;
@useResult
$Res call({
 void Function() onDismissLoadingToast
});




}
/// @nodoc
class _$LoginEventCopyWithImpl<$Res>
    implements $LoginEventCopyWith<$Res> {
  _$LoginEventCopyWithImpl(this._self, this._then);

  final LoginEvent _self;
  final $Res Function(LoginEvent) _then;

/// Create a copy of LoginEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? onDismissLoadingToast = null,}) {
  return _then(_self.copyWith(
onDismissLoadingToast: null == onDismissLoadingToast ? _self.onDismissLoadingToast : onDismissLoadingToast // ignore: cast_nullable_to_non_nullable
as void Function(),
  ));
}

}


/// Adds pattern-matching-related methods to [LoginEvent].
extension LoginEventPatterns on LoginEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _GoogleSignin value)?  googleSignin,TResult Function( _AppleSignin value)?  appleSignin,TResult Function( _GetAppleData value)?  getAppleData,TResult Function( _CheckUserExistance value)?  checkUserExistance,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GoogleSignin() when googleSignin != null:
return googleSignin(_that);case _AppleSignin() when appleSignin != null:
return appleSignin(_that);case _GetAppleData() when getAppleData != null:
return getAppleData(_that);case _CheckUserExistance() when checkUserExistance != null:
return checkUserExistance(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _GoogleSignin value)  googleSignin,required TResult Function( _AppleSignin value)  appleSignin,required TResult Function( _GetAppleData value)  getAppleData,required TResult Function( _CheckUserExistance value)  checkUserExistance,}){
final _that = this;
switch (_that) {
case _GoogleSignin():
return googleSignin(_that);case _AppleSignin():
return appleSignin(_that);case _GetAppleData():
return getAppleData(_that);case _CheckUserExistance():
return checkUserExistance(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _GoogleSignin value)?  googleSignin,TResult? Function( _AppleSignin value)?  appleSignin,TResult? Function( _GetAppleData value)?  getAppleData,TResult? Function( _CheckUserExistance value)?  checkUserExistance,}){
final _that = this;
switch (_that) {
case _GoogleSignin() when googleSignin != null:
return googleSignin(_that);case _AppleSignin() when appleSignin != null:
return appleSignin(_that);case _GetAppleData() when getAppleData != null:
return getAppleData(_that);case _CheckUserExistance() when checkUserExistance != null:
return checkUserExistance(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( void Function() onDismissLoadingToast)?  googleSignin,TResult Function( void Function() onDismissLoadingToast)?  appleSignin,TResult Function( void Function() onDismissLoadingToast)?  getAppleData,TResult Function( void Function() onDismissLoadingToast)?  checkUserExistance,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GoogleSignin() when googleSignin != null:
return googleSignin(_that.onDismissLoadingToast);case _AppleSignin() when appleSignin != null:
return appleSignin(_that.onDismissLoadingToast);case _GetAppleData() when getAppleData != null:
return getAppleData(_that.onDismissLoadingToast);case _CheckUserExistance() when checkUserExistance != null:
return checkUserExistance(_that.onDismissLoadingToast);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( void Function() onDismissLoadingToast)  googleSignin,required TResult Function( void Function() onDismissLoadingToast)  appleSignin,required TResult Function( void Function() onDismissLoadingToast)  getAppleData,required TResult Function( void Function() onDismissLoadingToast)  checkUserExistance,}) {final _that = this;
switch (_that) {
case _GoogleSignin():
return googleSignin(_that.onDismissLoadingToast);case _AppleSignin():
return appleSignin(_that.onDismissLoadingToast);case _GetAppleData():
return getAppleData(_that.onDismissLoadingToast);case _CheckUserExistance():
return checkUserExistance(_that.onDismissLoadingToast);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( void Function() onDismissLoadingToast)?  googleSignin,TResult? Function( void Function() onDismissLoadingToast)?  appleSignin,TResult? Function( void Function() onDismissLoadingToast)?  getAppleData,TResult? Function( void Function() onDismissLoadingToast)?  checkUserExistance,}) {final _that = this;
switch (_that) {
case _GoogleSignin() when googleSignin != null:
return googleSignin(_that.onDismissLoadingToast);case _AppleSignin() when appleSignin != null:
return appleSignin(_that.onDismissLoadingToast);case _GetAppleData() when getAppleData != null:
return getAppleData(_that.onDismissLoadingToast);case _CheckUserExistance() when checkUserExistance != null:
return checkUserExistance(_that.onDismissLoadingToast);case _:
  return null;

}
}

}

/// @nodoc


class _GoogleSignin implements LoginEvent {
  const _GoogleSignin(this.onDismissLoadingToast);
  

@override final  void Function() onDismissLoadingToast;

/// Create a copy of LoginEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GoogleSigninCopyWith<_GoogleSignin> get copyWith => __$GoogleSigninCopyWithImpl<_GoogleSignin>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GoogleSignin&&(identical(other.onDismissLoadingToast, onDismissLoadingToast) || other.onDismissLoadingToast == onDismissLoadingToast));
}


@override
int get hashCode => Object.hash(runtimeType,onDismissLoadingToast);

@override
String toString() {
  return 'LoginEvent.googleSignin(onDismissLoadingToast: $onDismissLoadingToast)';
}


}

/// @nodoc
abstract mixin class _$GoogleSigninCopyWith<$Res> implements $LoginEventCopyWith<$Res> {
  factory _$GoogleSigninCopyWith(_GoogleSignin value, $Res Function(_GoogleSignin) _then) = __$GoogleSigninCopyWithImpl;
@override @useResult
$Res call({
 void Function() onDismissLoadingToast
});




}
/// @nodoc
class __$GoogleSigninCopyWithImpl<$Res>
    implements _$GoogleSigninCopyWith<$Res> {
  __$GoogleSigninCopyWithImpl(this._self, this._then);

  final _GoogleSignin _self;
  final $Res Function(_GoogleSignin) _then;

/// Create a copy of LoginEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? onDismissLoadingToast = null,}) {
  return _then(_GoogleSignin(
null == onDismissLoadingToast ? _self.onDismissLoadingToast : onDismissLoadingToast // ignore: cast_nullable_to_non_nullable
as void Function(),
  ));
}


}

/// @nodoc


class _AppleSignin implements LoginEvent {
  const _AppleSignin(this.onDismissLoadingToast);
  

@override final  void Function() onDismissLoadingToast;

/// Create a copy of LoginEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppleSigninCopyWith<_AppleSignin> get copyWith => __$AppleSigninCopyWithImpl<_AppleSignin>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppleSignin&&(identical(other.onDismissLoadingToast, onDismissLoadingToast) || other.onDismissLoadingToast == onDismissLoadingToast));
}


@override
int get hashCode => Object.hash(runtimeType,onDismissLoadingToast);

@override
String toString() {
  return 'LoginEvent.appleSignin(onDismissLoadingToast: $onDismissLoadingToast)';
}


}

/// @nodoc
abstract mixin class _$AppleSigninCopyWith<$Res> implements $LoginEventCopyWith<$Res> {
  factory _$AppleSigninCopyWith(_AppleSignin value, $Res Function(_AppleSignin) _then) = __$AppleSigninCopyWithImpl;
@override @useResult
$Res call({
 void Function() onDismissLoadingToast
});




}
/// @nodoc
class __$AppleSigninCopyWithImpl<$Res>
    implements _$AppleSigninCopyWith<$Res> {
  __$AppleSigninCopyWithImpl(this._self, this._then);

  final _AppleSignin _self;
  final $Res Function(_AppleSignin) _then;

/// Create a copy of LoginEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? onDismissLoadingToast = null,}) {
  return _then(_AppleSignin(
null == onDismissLoadingToast ? _self.onDismissLoadingToast : onDismissLoadingToast // ignore: cast_nullable_to_non_nullable
as void Function(),
  ));
}


}

/// @nodoc


class _GetAppleData implements LoginEvent {
  const _GetAppleData(this.onDismissLoadingToast);
  

@override final  void Function() onDismissLoadingToast;

/// Create a copy of LoginEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetAppleDataCopyWith<_GetAppleData> get copyWith => __$GetAppleDataCopyWithImpl<_GetAppleData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetAppleData&&(identical(other.onDismissLoadingToast, onDismissLoadingToast) || other.onDismissLoadingToast == onDismissLoadingToast));
}


@override
int get hashCode => Object.hash(runtimeType,onDismissLoadingToast);

@override
String toString() {
  return 'LoginEvent.getAppleData(onDismissLoadingToast: $onDismissLoadingToast)';
}


}

/// @nodoc
abstract mixin class _$GetAppleDataCopyWith<$Res> implements $LoginEventCopyWith<$Res> {
  factory _$GetAppleDataCopyWith(_GetAppleData value, $Res Function(_GetAppleData) _then) = __$GetAppleDataCopyWithImpl;
@override @useResult
$Res call({
 void Function() onDismissLoadingToast
});




}
/// @nodoc
class __$GetAppleDataCopyWithImpl<$Res>
    implements _$GetAppleDataCopyWith<$Res> {
  __$GetAppleDataCopyWithImpl(this._self, this._then);

  final _GetAppleData _self;
  final $Res Function(_GetAppleData) _then;

/// Create a copy of LoginEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? onDismissLoadingToast = null,}) {
  return _then(_GetAppleData(
null == onDismissLoadingToast ? _self.onDismissLoadingToast : onDismissLoadingToast // ignore: cast_nullable_to_non_nullable
as void Function(),
  ));
}


}

/// @nodoc


class _CheckUserExistance implements LoginEvent {
  const _CheckUserExistance(this.onDismissLoadingToast);
  

@override final  void Function() onDismissLoadingToast;

/// Create a copy of LoginEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckUserExistanceCopyWith<_CheckUserExistance> get copyWith => __$CheckUserExistanceCopyWithImpl<_CheckUserExistance>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckUserExistance&&(identical(other.onDismissLoadingToast, onDismissLoadingToast) || other.onDismissLoadingToast == onDismissLoadingToast));
}


@override
int get hashCode => Object.hash(runtimeType,onDismissLoadingToast);

@override
String toString() {
  return 'LoginEvent.checkUserExistance(onDismissLoadingToast: $onDismissLoadingToast)';
}


}

/// @nodoc
abstract mixin class _$CheckUserExistanceCopyWith<$Res> implements $LoginEventCopyWith<$Res> {
  factory _$CheckUserExistanceCopyWith(_CheckUserExistance value, $Res Function(_CheckUserExistance) _then) = __$CheckUserExistanceCopyWithImpl;
@override @useResult
$Res call({
 void Function() onDismissLoadingToast
});




}
/// @nodoc
class __$CheckUserExistanceCopyWithImpl<$Res>
    implements _$CheckUserExistanceCopyWith<$Res> {
  __$CheckUserExistanceCopyWithImpl(this._self, this._then);

  final _CheckUserExistance _self;
  final $Res Function(_CheckUserExistance) _then;

/// Create a copy of LoginEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? onDismissLoadingToast = null,}) {
  return _then(_CheckUserExistance(
null == onDismissLoadingToast ? _self.onDismissLoadingToast : onDismissLoadingToast // ignore: cast_nullable_to_non_nullable
as void Function(),
  ));
}


}

/// @nodoc
mixin _$LoginState {

 LoginProccessState get proccessState;
/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginStateCopyWith<LoginState> get copyWith => _$LoginStateCopyWithImpl<LoginState>(this as LoginState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginState&&(identical(other.proccessState, proccessState) || other.proccessState == proccessState));
}


@override
int get hashCode => Object.hash(runtimeType,proccessState);

@override
String toString() {
  return 'LoginState(proccessState: $proccessState)';
}


}

/// @nodoc
abstract mixin class $LoginStateCopyWith<$Res>  {
  factory $LoginStateCopyWith(LoginState value, $Res Function(LoginState) _then) = _$LoginStateCopyWithImpl;
@useResult
$Res call({
 LoginProccessState proccessState
});


$LoginProccessStateCopyWith<$Res> get proccessState;

}
/// @nodoc
class _$LoginStateCopyWithImpl<$Res>
    implements $LoginStateCopyWith<$Res> {
  _$LoginStateCopyWithImpl(this._self, this._then);

  final LoginState _self;
  final $Res Function(LoginState) _then;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? proccessState = null,}) {
  return _then(_self.copyWith(
proccessState: null == proccessState ? _self.proccessState : proccessState // ignore: cast_nullable_to_non_nullable
as LoginProccessState,
  ));
}
/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LoginProccessStateCopyWith<$Res> get proccessState {
  
  return $LoginProccessStateCopyWith<$Res>(_self.proccessState, (value) {
    return _then(_self.copyWith(proccessState: value));
  });
}
}


/// Adds pattern-matching-related methods to [LoginState].
extension LoginStatePatterns on LoginState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoginState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoginState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoginState value)  $default,){
final _that = this;
switch (_that) {
case _LoginState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoginState value)?  $default,){
final _that = this;
switch (_that) {
case _LoginState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LoginProccessState proccessState)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoginState() when $default != null:
return $default(_that.proccessState);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LoginProccessState proccessState)  $default,) {final _that = this;
switch (_that) {
case _LoginState():
return $default(_that.proccessState);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LoginProccessState proccessState)?  $default,) {final _that = this;
switch (_that) {
case _LoginState() when $default != null:
return $default(_that.proccessState);case _:
  return null;

}
}

}

/// @nodoc


class _LoginState implements LoginState {
  const _LoginState({this.proccessState = const LoginProccessState.idle()});
  

@override@JsonKey() final  LoginProccessState proccessState;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginStateCopyWith<_LoginState> get copyWith => __$LoginStateCopyWithImpl<_LoginState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginState&&(identical(other.proccessState, proccessState) || other.proccessState == proccessState));
}


@override
int get hashCode => Object.hash(runtimeType,proccessState);

@override
String toString() {
  return 'LoginState(proccessState: $proccessState)';
}


}

/// @nodoc
abstract mixin class _$LoginStateCopyWith<$Res> implements $LoginStateCopyWith<$Res> {
  factory _$LoginStateCopyWith(_LoginState value, $Res Function(_LoginState) _then) = __$LoginStateCopyWithImpl;
@override @useResult
$Res call({
 LoginProccessState proccessState
});


@override $LoginProccessStateCopyWith<$Res> get proccessState;

}
/// @nodoc
class __$LoginStateCopyWithImpl<$Res>
    implements _$LoginStateCopyWith<$Res> {
  __$LoginStateCopyWithImpl(this._self, this._then);

  final _LoginState _self;
  final $Res Function(_LoginState) _then;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? proccessState = null,}) {
  return _then(_LoginState(
proccessState: null == proccessState ? _self.proccessState : proccessState // ignore: cast_nullable_to_non_nullable
as LoginProccessState,
  ));
}

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LoginProccessStateCopyWith<$Res> get proccessState {
  
  return $LoginProccessStateCopyWith<$Res>(_self.proccessState, (value) {
    return _then(_self.copyWith(proccessState: value));
  });
}
}

/// @nodoc
mixin _$LoginProccessState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginProccessState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginProccessState()';
}


}

/// @nodoc
class $LoginProccessStateCopyWith<$Res>  {
$LoginProccessStateCopyWith(LoginProccessState _, $Res Function(LoginProccessState) __);
}


/// Adds pattern-matching-related methods to [LoginProccessState].
extension LoginProccessStatePatterns on LoginProccessState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Idle value)?  idle,TResult Function( _Loading value)?  loading,TResult Function( _Success value)?  success,TResult Function( _Error value)?  error,TResult Function( _AppleDataReceived value)?  appleDataReceived,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Idle() when idle != null:
return idle(_that);case _Loading() when loading != null:
return loading(_that);case _Success() when success != null:
return success(_that);case _Error() when error != null:
return error(_that);case _AppleDataReceived() when appleDataReceived != null:
return appleDataReceived(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Idle value)  idle,required TResult Function( _Loading value)  loading,required TResult Function( _Success value)  success,required TResult Function( _Error value)  error,required TResult Function( _AppleDataReceived value)  appleDataReceived,}){
final _that = this;
switch (_that) {
case _Idle():
return idle(_that);case _Loading():
return loading(_that);case _Success():
return success(_that);case _Error():
return error(_that);case _AppleDataReceived():
return appleDataReceived(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Idle value)?  idle,TResult? Function( _Loading value)?  loading,TResult? Function( _Success value)?  success,TResult? Function( _Error value)?  error,TResult? Function( _AppleDataReceived value)?  appleDataReceived,}){
final _that = this;
switch (_that) {
case _Idle() when idle != null:
return idle(_that);case _Loading() when loading != null:
return loading(_that);case _Success() when success != null:
return success(_that);case _Error() when error != null:
return error(_that);case _AppleDataReceived() when appleDataReceived != null:
return appleDataReceived(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  loading,TResult Function( bool hasAccount)?  success,TResult Function( String message)?  error,TResult Function( Map<String, String?> appleData)?  appleDataReceived,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Idle() when idle != null:
return idle();case _Loading() when loading != null:
return loading();case _Success() when success != null:
return success(_that.hasAccount);case _Error() when error != null:
return error(_that.message);case _AppleDataReceived() when appleDataReceived != null:
return appleDataReceived(_that.appleData);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  loading,required TResult Function( bool hasAccount)  success,required TResult Function( String message)  error,required TResult Function( Map<String, String?> appleData)  appleDataReceived,}) {final _that = this;
switch (_that) {
case _Idle():
return idle();case _Loading():
return loading();case _Success():
return success(_that.hasAccount);case _Error():
return error(_that.message);case _AppleDataReceived():
return appleDataReceived(_that.appleData);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  loading,TResult? Function( bool hasAccount)?  success,TResult? Function( String message)?  error,TResult? Function( Map<String, String?> appleData)?  appleDataReceived,}) {final _that = this;
switch (_that) {
case _Idle() when idle != null:
return idle();case _Loading() when loading != null:
return loading();case _Success() when success != null:
return success(_that.hasAccount);case _Error() when error != null:
return error(_that.message);case _AppleDataReceived() when appleDataReceived != null:
return appleDataReceived(_that.appleData);case _:
  return null;

}
}

}

/// @nodoc


class _Idle implements LoginProccessState {
  const _Idle();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Idle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginProccessState.idle()';
}


}




/// @nodoc


class _Loading implements LoginProccessState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginProccessState.loading()';
}


}




/// @nodoc


class _Success implements LoginProccessState {
  const _Success(this.hasAccount);
  

 final  bool hasAccount;

/// Create a copy of LoginProccessState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuccessCopyWith<_Success> get copyWith => __$SuccessCopyWithImpl<_Success>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Success&&(identical(other.hasAccount, hasAccount) || other.hasAccount == hasAccount));
}


@override
int get hashCode => Object.hash(runtimeType,hasAccount);

@override
String toString() {
  return 'LoginProccessState.success(hasAccount: $hasAccount)';
}


}

/// @nodoc
abstract mixin class _$SuccessCopyWith<$Res> implements $LoginProccessStateCopyWith<$Res> {
  factory _$SuccessCopyWith(_Success value, $Res Function(_Success) _then) = __$SuccessCopyWithImpl;
@useResult
$Res call({
 bool hasAccount
});




}
/// @nodoc
class __$SuccessCopyWithImpl<$Res>
    implements _$SuccessCopyWith<$Res> {
  __$SuccessCopyWithImpl(this._self, this._then);

  final _Success _self;
  final $Res Function(_Success) _then;

/// Create a copy of LoginProccessState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? hasAccount = null,}) {
  return _then(_Success(
null == hasAccount ? _self.hasAccount : hasAccount // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _Error implements LoginProccessState {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of LoginProccessState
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
  return 'LoginProccessState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $LoginProccessStateCopyWith<$Res> {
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

/// Create a copy of LoginProccessState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _AppleDataReceived implements LoginProccessState {
  const _AppleDataReceived(final  Map<String, String?> appleData): _appleData = appleData;
  

 final  Map<String, String?> _appleData;
 Map<String, String?> get appleData {
  if (_appleData is EqualUnmodifiableMapView) return _appleData;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_appleData);
}


/// Create a copy of LoginProccessState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppleDataReceivedCopyWith<_AppleDataReceived> get copyWith => __$AppleDataReceivedCopyWithImpl<_AppleDataReceived>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppleDataReceived&&const DeepCollectionEquality().equals(other._appleData, _appleData));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_appleData));

@override
String toString() {
  return 'LoginProccessState.appleDataReceived(appleData: $appleData)';
}


}

/// @nodoc
abstract mixin class _$AppleDataReceivedCopyWith<$Res> implements $LoginProccessStateCopyWith<$Res> {
  factory _$AppleDataReceivedCopyWith(_AppleDataReceived value, $Res Function(_AppleDataReceived) _then) = __$AppleDataReceivedCopyWithImpl;
@useResult
$Res call({
 Map<String, String?> appleData
});




}
/// @nodoc
class __$AppleDataReceivedCopyWithImpl<$Res>
    implements _$AppleDataReceivedCopyWith<$Res> {
  __$AppleDataReceivedCopyWithImpl(this._self, this._then);

  final _AppleDataReceived _self;
  final $Res Function(_AppleDataReceived) _then;

/// Create a copy of LoginProccessState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? appleData = null,}) {
  return _then(_AppleDataReceived(
null == appleData ? _self._appleData : appleData // ignore: cast_nullable_to_non_nullable
as Map<String, String?>,
  ));
}


}

// dart format on
