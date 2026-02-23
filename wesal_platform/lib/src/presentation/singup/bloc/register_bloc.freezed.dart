// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'register_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RegisterEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RegisterEvent()';
}


}

/// @nodoc
class $RegisterEventCopyWith<$Res>  {
$RegisterEventCopyWith(RegisterEvent _, $Res Function(RegisterEvent) __);
}


/// Adds pattern-matching-related methods to [RegisterEvent].
extension RegisterEventPatterns on RegisterEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _NextStep value)?  nextStep,TResult Function( _PreviousStep value)?  previousStep,TResult Function( _NameChanged value)?  nameChanged,TResult Function( _PrePopulateAppleData value)?  prePopulateAppleData,TResult Function( _DateOfBirthChanged value)?  dateOfBirthChanged,TResult Function( _GenderChanged value)?  genderChanged,TResult Function( _AddImage value)?  addImage,TResult Function( _RemoveImage value)?  removeImage,TResult Function( _SetMainImage value)?  setMainImage,TResult Function( _ShouldSkipAddingImage value)?  shouldSkipAddingImage,TResult Function( _AddAvatar value)?  addAvatar,TResult Function( _AddHobby value)?  addHobby,TResult Function( _RemoveHobby value)?  removeHobby,TResult Function( _EnterEducation value)?  enterEducation,TResult Function( _EnterAccubation value)?  enterAccubation,TResult Function( _SkipEducation value)?  skipEducation,TResult Function( _SubmitUserInfo value)?  subimtUserInfo,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NextStep() when nextStep != null:
return nextStep(_that);case _PreviousStep() when previousStep != null:
return previousStep(_that);case _NameChanged() when nameChanged != null:
return nameChanged(_that);case _PrePopulateAppleData() when prePopulateAppleData != null:
return prePopulateAppleData(_that);case _DateOfBirthChanged() when dateOfBirthChanged != null:
return dateOfBirthChanged(_that);case _GenderChanged() when genderChanged != null:
return genderChanged(_that);case _AddImage() when addImage != null:
return addImage(_that);case _RemoveImage() when removeImage != null:
return removeImage(_that);case _SetMainImage() when setMainImage != null:
return setMainImage(_that);case _ShouldSkipAddingImage() when shouldSkipAddingImage != null:
return shouldSkipAddingImage(_that);case _AddAvatar() when addAvatar != null:
return addAvatar(_that);case _AddHobby() when addHobby != null:
return addHobby(_that);case _RemoveHobby() when removeHobby != null:
return removeHobby(_that);case _EnterEducation() when enterEducation != null:
return enterEducation(_that);case _EnterAccubation() when enterAccubation != null:
return enterAccubation(_that);case _SkipEducation() when skipEducation != null:
return skipEducation(_that);case _SubmitUserInfo() when subimtUserInfo != null:
return subimtUserInfo(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _NextStep value)  nextStep,required TResult Function( _PreviousStep value)  previousStep,required TResult Function( _NameChanged value)  nameChanged,required TResult Function( _PrePopulateAppleData value)  prePopulateAppleData,required TResult Function( _DateOfBirthChanged value)  dateOfBirthChanged,required TResult Function( _GenderChanged value)  genderChanged,required TResult Function( _AddImage value)  addImage,required TResult Function( _RemoveImage value)  removeImage,required TResult Function( _SetMainImage value)  setMainImage,required TResult Function( _ShouldSkipAddingImage value)  shouldSkipAddingImage,required TResult Function( _AddAvatar value)  addAvatar,required TResult Function( _AddHobby value)  addHobby,required TResult Function( _RemoveHobby value)  removeHobby,required TResult Function( _EnterEducation value)  enterEducation,required TResult Function( _EnterAccubation value)  enterAccubation,required TResult Function( _SkipEducation value)  skipEducation,required TResult Function( _SubmitUserInfo value)  subimtUserInfo,}){
final _that = this;
switch (_that) {
case _NextStep():
return nextStep(_that);case _PreviousStep():
return previousStep(_that);case _NameChanged():
return nameChanged(_that);case _PrePopulateAppleData():
return prePopulateAppleData(_that);case _DateOfBirthChanged():
return dateOfBirthChanged(_that);case _GenderChanged():
return genderChanged(_that);case _AddImage():
return addImage(_that);case _RemoveImage():
return removeImage(_that);case _SetMainImage():
return setMainImage(_that);case _ShouldSkipAddingImage():
return shouldSkipAddingImage(_that);case _AddAvatar():
return addAvatar(_that);case _AddHobby():
return addHobby(_that);case _RemoveHobby():
return removeHobby(_that);case _EnterEducation():
return enterEducation(_that);case _EnterAccubation():
return enterAccubation(_that);case _SkipEducation():
return skipEducation(_that);case _SubmitUserInfo():
return subimtUserInfo(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _NextStep value)?  nextStep,TResult? Function( _PreviousStep value)?  previousStep,TResult? Function( _NameChanged value)?  nameChanged,TResult? Function( _PrePopulateAppleData value)?  prePopulateAppleData,TResult? Function( _DateOfBirthChanged value)?  dateOfBirthChanged,TResult? Function( _GenderChanged value)?  genderChanged,TResult? Function( _AddImage value)?  addImage,TResult? Function( _RemoveImage value)?  removeImage,TResult? Function( _SetMainImage value)?  setMainImage,TResult? Function( _ShouldSkipAddingImage value)?  shouldSkipAddingImage,TResult? Function( _AddAvatar value)?  addAvatar,TResult? Function( _AddHobby value)?  addHobby,TResult? Function( _RemoveHobby value)?  removeHobby,TResult? Function( _EnterEducation value)?  enterEducation,TResult? Function( _EnterAccubation value)?  enterAccubation,TResult? Function( _SkipEducation value)?  skipEducation,TResult? Function( _SubmitUserInfo value)?  subimtUserInfo,}){
final _that = this;
switch (_that) {
case _NextStep() when nextStep != null:
return nextStep(_that);case _PreviousStep() when previousStep != null:
return previousStep(_that);case _NameChanged() when nameChanged != null:
return nameChanged(_that);case _PrePopulateAppleData() when prePopulateAppleData != null:
return prePopulateAppleData(_that);case _DateOfBirthChanged() when dateOfBirthChanged != null:
return dateOfBirthChanged(_that);case _GenderChanged() when genderChanged != null:
return genderChanged(_that);case _AddImage() when addImage != null:
return addImage(_that);case _RemoveImage() when removeImage != null:
return removeImage(_that);case _SetMainImage() when setMainImage != null:
return setMainImage(_that);case _ShouldSkipAddingImage() when shouldSkipAddingImage != null:
return shouldSkipAddingImage(_that);case _AddAvatar() when addAvatar != null:
return addAvatar(_that);case _AddHobby() when addHobby != null:
return addHobby(_that);case _RemoveHobby() when removeHobby != null:
return removeHobby(_that);case _EnterEducation() when enterEducation != null:
return enterEducation(_that);case _EnterAccubation() when enterAccubation != null:
return enterAccubation(_that);case _SkipEducation() when skipEducation != null:
return skipEducation(_that);case _SubmitUserInfo() when subimtUserInfo != null:
return subimtUserInfo(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  nextStep,TResult Function()?  previousStep,TResult Function( String name)?  nameChanged,TResult Function( Map<String, String?> appleData)?  prePopulateAppleData,TResult Function( String dateOfBirth)?  dateOfBirthChanged,TResult Function( String gender)?  genderChanged,TResult Function( File image)?  addImage,TResult Function( File image)?  removeImage,TResult Function( File image)?  setMainImage,TResult Function( bool shouldSkip)?  shouldSkipAddingImage,TResult Function( String avatar)?  addAvatar,TResult Function( String hobby)?  addHobby,TResult Function( String hobby)?  removeHobby,TResult Function( String education)?  enterEducation,TResult Function( String accubation)?  enterAccubation,TResult Function()?  skipEducation,TResult Function( void Function() onSuccess,  void Function() onFailure)?  subimtUserInfo,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NextStep() when nextStep != null:
return nextStep();case _PreviousStep() when previousStep != null:
return previousStep();case _NameChanged() when nameChanged != null:
return nameChanged(_that.name);case _PrePopulateAppleData() when prePopulateAppleData != null:
return prePopulateAppleData(_that.appleData);case _DateOfBirthChanged() when dateOfBirthChanged != null:
return dateOfBirthChanged(_that.dateOfBirth);case _GenderChanged() when genderChanged != null:
return genderChanged(_that.gender);case _AddImage() when addImage != null:
return addImage(_that.image);case _RemoveImage() when removeImage != null:
return removeImage(_that.image);case _SetMainImage() when setMainImage != null:
return setMainImage(_that.image);case _ShouldSkipAddingImage() when shouldSkipAddingImage != null:
return shouldSkipAddingImage(_that.shouldSkip);case _AddAvatar() when addAvatar != null:
return addAvatar(_that.avatar);case _AddHobby() when addHobby != null:
return addHobby(_that.hobby);case _RemoveHobby() when removeHobby != null:
return removeHobby(_that.hobby);case _EnterEducation() when enterEducation != null:
return enterEducation(_that.education);case _EnterAccubation() when enterAccubation != null:
return enterAccubation(_that.accubation);case _SkipEducation() when skipEducation != null:
return skipEducation();case _SubmitUserInfo() when subimtUserInfo != null:
return subimtUserInfo(_that.onSuccess,_that.onFailure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  nextStep,required TResult Function()  previousStep,required TResult Function( String name)  nameChanged,required TResult Function( Map<String, String?> appleData)  prePopulateAppleData,required TResult Function( String dateOfBirth)  dateOfBirthChanged,required TResult Function( String gender)  genderChanged,required TResult Function( File image)  addImage,required TResult Function( File image)  removeImage,required TResult Function( File image)  setMainImage,required TResult Function( bool shouldSkip)  shouldSkipAddingImage,required TResult Function( String avatar)  addAvatar,required TResult Function( String hobby)  addHobby,required TResult Function( String hobby)  removeHobby,required TResult Function( String education)  enterEducation,required TResult Function( String accubation)  enterAccubation,required TResult Function()  skipEducation,required TResult Function( void Function() onSuccess,  void Function() onFailure)  subimtUserInfo,}) {final _that = this;
switch (_that) {
case _NextStep():
return nextStep();case _PreviousStep():
return previousStep();case _NameChanged():
return nameChanged(_that.name);case _PrePopulateAppleData():
return prePopulateAppleData(_that.appleData);case _DateOfBirthChanged():
return dateOfBirthChanged(_that.dateOfBirth);case _GenderChanged():
return genderChanged(_that.gender);case _AddImage():
return addImage(_that.image);case _RemoveImage():
return removeImage(_that.image);case _SetMainImage():
return setMainImage(_that.image);case _ShouldSkipAddingImage():
return shouldSkipAddingImage(_that.shouldSkip);case _AddAvatar():
return addAvatar(_that.avatar);case _AddHobby():
return addHobby(_that.hobby);case _RemoveHobby():
return removeHobby(_that.hobby);case _EnterEducation():
return enterEducation(_that.education);case _EnterAccubation():
return enterAccubation(_that.accubation);case _SkipEducation():
return skipEducation();case _SubmitUserInfo():
return subimtUserInfo(_that.onSuccess,_that.onFailure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  nextStep,TResult? Function()?  previousStep,TResult? Function( String name)?  nameChanged,TResult? Function( Map<String, String?> appleData)?  prePopulateAppleData,TResult? Function( String dateOfBirth)?  dateOfBirthChanged,TResult? Function( String gender)?  genderChanged,TResult? Function( File image)?  addImage,TResult? Function( File image)?  removeImage,TResult? Function( File image)?  setMainImage,TResult? Function( bool shouldSkip)?  shouldSkipAddingImage,TResult? Function( String avatar)?  addAvatar,TResult? Function( String hobby)?  addHobby,TResult? Function( String hobby)?  removeHobby,TResult? Function( String education)?  enterEducation,TResult? Function( String accubation)?  enterAccubation,TResult? Function()?  skipEducation,TResult? Function( void Function() onSuccess,  void Function() onFailure)?  subimtUserInfo,}) {final _that = this;
switch (_that) {
case _NextStep() when nextStep != null:
return nextStep();case _PreviousStep() when previousStep != null:
return previousStep();case _NameChanged() when nameChanged != null:
return nameChanged(_that.name);case _PrePopulateAppleData() when prePopulateAppleData != null:
return prePopulateAppleData(_that.appleData);case _DateOfBirthChanged() when dateOfBirthChanged != null:
return dateOfBirthChanged(_that.dateOfBirth);case _GenderChanged() when genderChanged != null:
return genderChanged(_that.gender);case _AddImage() when addImage != null:
return addImage(_that.image);case _RemoveImage() when removeImage != null:
return removeImage(_that.image);case _SetMainImage() when setMainImage != null:
return setMainImage(_that.image);case _ShouldSkipAddingImage() when shouldSkipAddingImage != null:
return shouldSkipAddingImage(_that.shouldSkip);case _AddAvatar() when addAvatar != null:
return addAvatar(_that.avatar);case _AddHobby() when addHobby != null:
return addHobby(_that.hobby);case _RemoveHobby() when removeHobby != null:
return removeHobby(_that.hobby);case _EnterEducation() when enterEducation != null:
return enterEducation(_that.education);case _EnterAccubation() when enterAccubation != null:
return enterAccubation(_that.accubation);case _SkipEducation() when skipEducation != null:
return skipEducation();case _SubmitUserInfo() when subimtUserInfo != null:
return subimtUserInfo(_that.onSuccess,_that.onFailure);case _:
  return null;

}
}

}

/// @nodoc


class _NextStep implements RegisterEvent {
  const _NextStep();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NextStep);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RegisterEvent.nextStep()';
}


}




/// @nodoc


class _PreviousStep implements RegisterEvent {
  const _PreviousStep();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PreviousStep);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RegisterEvent.previousStep()';
}


}




/// @nodoc


class _NameChanged implements RegisterEvent {
  const _NameChanged(this.name);
  

 final  String name;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NameChangedCopyWith<_NameChanged> get copyWith => __$NameChangedCopyWithImpl<_NameChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NameChanged&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,name);

@override
String toString() {
  return 'RegisterEvent.nameChanged(name: $name)';
}


}

/// @nodoc
abstract mixin class _$NameChangedCopyWith<$Res> implements $RegisterEventCopyWith<$Res> {
  factory _$NameChangedCopyWith(_NameChanged value, $Res Function(_NameChanged) _then) = __$NameChangedCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class __$NameChangedCopyWithImpl<$Res>
    implements _$NameChangedCopyWith<$Res> {
  __$NameChangedCopyWithImpl(this._self, this._then);

  final _NameChanged _self;
  final $Res Function(_NameChanged) _then;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_NameChanged(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _PrePopulateAppleData implements RegisterEvent {
  const _PrePopulateAppleData(final  Map<String, String?> appleData): _appleData = appleData;
  

 final  Map<String, String?> _appleData;
 Map<String, String?> get appleData {
  if (_appleData is EqualUnmodifiableMapView) return _appleData;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_appleData);
}


/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrePopulateAppleDataCopyWith<_PrePopulateAppleData> get copyWith => __$PrePopulateAppleDataCopyWithImpl<_PrePopulateAppleData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrePopulateAppleData&&const DeepCollectionEquality().equals(other._appleData, _appleData));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_appleData));

@override
String toString() {
  return 'RegisterEvent.prePopulateAppleData(appleData: $appleData)';
}


}

/// @nodoc
abstract mixin class _$PrePopulateAppleDataCopyWith<$Res> implements $RegisterEventCopyWith<$Res> {
  factory _$PrePopulateAppleDataCopyWith(_PrePopulateAppleData value, $Res Function(_PrePopulateAppleData) _then) = __$PrePopulateAppleDataCopyWithImpl;
@useResult
$Res call({
 Map<String, String?> appleData
});




}
/// @nodoc
class __$PrePopulateAppleDataCopyWithImpl<$Res>
    implements _$PrePopulateAppleDataCopyWith<$Res> {
  __$PrePopulateAppleDataCopyWithImpl(this._self, this._then);

  final _PrePopulateAppleData _self;
  final $Res Function(_PrePopulateAppleData) _then;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? appleData = null,}) {
  return _then(_PrePopulateAppleData(
null == appleData ? _self._appleData : appleData // ignore: cast_nullable_to_non_nullable
as Map<String, String?>,
  ));
}


}

/// @nodoc


class _DateOfBirthChanged implements RegisterEvent {
  const _DateOfBirthChanged(this.dateOfBirth);
  

 final  String dateOfBirth;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DateOfBirthChangedCopyWith<_DateOfBirthChanged> get copyWith => __$DateOfBirthChangedCopyWithImpl<_DateOfBirthChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DateOfBirthChanged&&(identical(other.dateOfBirth, dateOfBirth) || other.dateOfBirth == dateOfBirth));
}


@override
int get hashCode => Object.hash(runtimeType,dateOfBirth);

@override
String toString() {
  return 'RegisterEvent.dateOfBirthChanged(dateOfBirth: $dateOfBirth)';
}


}

/// @nodoc
abstract mixin class _$DateOfBirthChangedCopyWith<$Res> implements $RegisterEventCopyWith<$Res> {
  factory _$DateOfBirthChangedCopyWith(_DateOfBirthChanged value, $Res Function(_DateOfBirthChanged) _then) = __$DateOfBirthChangedCopyWithImpl;
@useResult
$Res call({
 String dateOfBirth
});




}
/// @nodoc
class __$DateOfBirthChangedCopyWithImpl<$Res>
    implements _$DateOfBirthChangedCopyWith<$Res> {
  __$DateOfBirthChangedCopyWithImpl(this._self, this._then);

  final _DateOfBirthChanged _self;
  final $Res Function(_DateOfBirthChanged) _then;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dateOfBirth = null,}) {
  return _then(_DateOfBirthChanged(
null == dateOfBirth ? _self.dateOfBirth : dateOfBirth // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _GenderChanged implements RegisterEvent {
  const _GenderChanged(this.gender);
  

 final  String gender;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GenderChangedCopyWith<_GenderChanged> get copyWith => __$GenderChangedCopyWithImpl<_GenderChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GenderChanged&&(identical(other.gender, gender) || other.gender == gender));
}


@override
int get hashCode => Object.hash(runtimeType,gender);

@override
String toString() {
  return 'RegisterEvent.genderChanged(gender: $gender)';
}


}

/// @nodoc
abstract mixin class _$GenderChangedCopyWith<$Res> implements $RegisterEventCopyWith<$Res> {
  factory _$GenderChangedCopyWith(_GenderChanged value, $Res Function(_GenderChanged) _then) = __$GenderChangedCopyWithImpl;
@useResult
$Res call({
 String gender
});




}
/// @nodoc
class __$GenderChangedCopyWithImpl<$Res>
    implements _$GenderChangedCopyWith<$Res> {
  __$GenderChangedCopyWithImpl(this._self, this._then);

  final _GenderChanged _self;
  final $Res Function(_GenderChanged) _then;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? gender = null,}) {
  return _then(_GenderChanged(
null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _AddImage implements RegisterEvent {
  const _AddImage(this.image);
  

 final  File image;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddImageCopyWith<_AddImage> get copyWith => __$AddImageCopyWithImpl<_AddImage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddImage&&(identical(other.image, image) || other.image == image));
}


@override
int get hashCode => Object.hash(runtimeType,image);

@override
String toString() {
  return 'RegisterEvent.addImage(image: $image)';
}


}

/// @nodoc
abstract mixin class _$AddImageCopyWith<$Res> implements $RegisterEventCopyWith<$Res> {
  factory _$AddImageCopyWith(_AddImage value, $Res Function(_AddImage) _then) = __$AddImageCopyWithImpl;
@useResult
$Res call({
 File image
});




}
/// @nodoc
class __$AddImageCopyWithImpl<$Res>
    implements _$AddImageCopyWith<$Res> {
  __$AddImageCopyWithImpl(this._self, this._then);

  final _AddImage _self;
  final $Res Function(_AddImage) _then;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? image = null,}) {
  return _then(_AddImage(
null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as File,
  ));
}


}

/// @nodoc


class _RemoveImage implements RegisterEvent {
  const _RemoveImage(this.image);
  

 final  File image;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RemoveImageCopyWith<_RemoveImage> get copyWith => __$RemoveImageCopyWithImpl<_RemoveImage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemoveImage&&(identical(other.image, image) || other.image == image));
}


@override
int get hashCode => Object.hash(runtimeType,image);

@override
String toString() {
  return 'RegisterEvent.removeImage(image: $image)';
}


}

/// @nodoc
abstract mixin class _$RemoveImageCopyWith<$Res> implements $RegisterEventCopyWith<$Res> {
  factory _$RemoveImageCopyWith(_RemoveImage value, $Res Function(_RemoveImage) _then) = __$RemoveImageCopyWithImpl;
@useResult
$Res call({
 File image
});




}
/// @nodoc
class __$RemoveImageCopyWithImpl<$Res>
    implements _$RemoveImageCopyWith<$Res> {
  __$RemoveImageCopyWithImpl(this._self, this._then);

  final _RemoveImage _self;
  final $Res Function(_RemoveImage) _then;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? image = null,}) {
  return _then(_RemoveImage(
null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as File,
  ));
}


}

/// @nodoc


class _SetMainImage implements RegisterEvent {
  const _SetMainImage(this.image);
  

 final  File image;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetMainImageCopyWith<_SetMainImage> get copyWith => __$SetMainImageCopyWithImpl<_SetMainImage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetMainImage&&(identical(other.image, image) || other.image == image));
}


@override
int get hashCode => Object.hash(runtimeType,image);

@override
String toString() {
  return 'RegisterEvent.setMainImage(image: $image)';
}


}

/// @nodoc
abstract mixin class _$SetMainImageCopyWith<$Res> implements $RegisterEventCopyWith<$Res> {
  factory _$SetMainImageCopyWith(_SetMainImage value, $Res Function(_SetMainImage) _then) = __$SetMainImageCopyWithImpl;
@useResult
$Res call({
 File image
});




}
/// @nodoc
class __$SetMainImageCopyWithImpl<$Res>
    implements _$SetMainImageCopyWith<$Res> {
  __$SetMainImageCopyWithImpl(this._self, this._then);

  final _SetMainImage _self;
  final $Res Function(_SetMainImage) _then;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? image = null,}) {
  return _then(_SetMainImage(
null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as File,
  ));
}


}

/// @nodoc


class _ShouldSkipAddingImage implements RegisterEvent {
  const _ShouldSkipAddingImage(this.shouldSkip);
  

 final  bool shouldSkip;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShouldSkipAddingImageCopyWith<_ShouldSkipAddingImage> get copyWith => __$ShouldSkipAddingImageCopyWithImpl<_ShouldSkipAddingImage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShouldSkipAddingImage&&(identical(other.shouldSkip, shouldSkip) || other.shouldSkip == shouldSkip));
}


@override
int get hashCode => Object.hash(runtimeType,shouldSkip);

@override
String toString() {
  return 'RegisterEvent.shouldSkipAddingImage(shouldSkip: $shouldSkip)';
}


}

/// @nodoc
abstract mixin class _$ShouldSkipAddingImageCopyWith<$Res> implements $RegisterEventCopyWith<$Res> {
  factory _$ShouldSkipAddingImageCopyWith(_ShouldSkipAddingImage value, $Res Function(_ShouldSkipAddingImage) _then) = __$ShouldSkipAddingImageCopyWithImpl;
@useResult
$Res call({
 bool shouldSkip
});




}
/// @nodoc
class __$ShouldSkipAddingImageCopyWithImpl<$Res>
    implements _$ShouldSkipAddingImageCopyWith<$Res> {
  __$ShouldSkipAddingImageCopyWithImpl(this._self, this._then);

  final _ShouldSkipAddingImage _self;
  final $Res Function(_ShouldSkipAddingImage) _then;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? shouldSkip = null,}) {
  return _then(_ShouldSkipAddingImage(
null == shouldSkip ? _self.shouldSkip : shouldSkip // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _AddAvatar implements RegisterEvent {
  const _AddAvatar(this.avatar);
  

 final  String avatar;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddAvatarCopyWith<_AddAvatar> get copyWith => __$AddAvatarCopyWithImpl<_AddAvatar>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddAvatar&&(identical(other.avatar, avatar) || other.avatar == avatar));
}


@override
int get hashCode => Object.hash(runtimeType,avatar);

@override
String toString() {
  return 'RegisterEvent.addAvatar(avatar: $avatar)';
}


}

/// @nodoc
abstract mixin class _$AddAvatarCopyWith<$Res> implements $RegisterEventCopyWith<$Res> {
  factory _$AddAvatarCopyWith(_AddAvatar value, $Res Function(_AddAvatar) _then) = __$AddAvatarCopyWithImpl;
@useResult
$Res call({
 String avatar
});




}
/// @nodoc
class __$AddAvatarCopyWithImpl<$Res>
    implements _$AddAvatarCopyWith<$Res> {
  __$AddAvatarCopyWithImpl(this._self, this._then);

  final _AddAvatar _self;
  final $Res Function(_AddAvatar) _then;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? avatar = null,}) {
  return _then(_AddAvatar(
null == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _AddHobby implements RegisterEvent {
  const _AddHobby(this.hobby);
  

 final  String hobby;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddHobbyCopyWith<_AddHobby> get copyWith => __$AddHobbyCopyWithImpl<_AddHobby>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddHobby&&(identical(other.hobby, hobby) || other.hobby == hobby));
}


@override
int get hashCode => Object.hash(runtimeType,hobby);

@override
String toString() {
  return 'RegisterEvent.addHobby(hobby: $hobby)';
}


}

/// @nodoc
abstract mixin class _$AddHobbyCopyWith<$Res> implements $RegisterEventCopyWith<$Res> {
  factory _$AddHobbyCopyWith(_AddHobby value, $Res Function(_AddHobby) _then) = __$AddHobbyCopyWithImpl;
@useResult
$Res call({
 String hobby
});




}
/// @nodoc
class __$AddHobbyCopyWithImpl<$Res>
    implements _$AddHobbyCopyWith<$Res> {
  __$AddHobbyCopyWithImpl(this._self, this._then);

  final _AddHobby _self;
  final $Res Function(_AddHobby) _then;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? hobby = null,}) {
  return _then(_AddHobby(
null == hobby ? _self.hobby : hobby // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _RemoveHobby implements RegisterEvent {
  const _RemoveHobby(this.hobby);
  

 final  String hobby;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RemoveHobbyCopyWith<_RemoveHobby> get copyWith => __$RemoveHobbyCopyWithImpl<_RemoveHobby>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemoveHobby&&(identical(other.hobby, hobby) || other.hobby == hobby));
}


@override
int get hashCode => Object.hash(runtimeType,hobby);

@override
String toString() {
  return 'RegisterEvent.removeHobby(hobby: $hobby)';
}


}

/// @nodoc
abstract mixin class _$RemoveHobbyCopyWith<$Res> implements $RegisterEventCopyWith<$Res> {
  factory _$RemoveHobbyCopyWith(_RemoveHobby value, $Res Function(_RemoveHobby) _then) = __$RemoveHobbyCopyWithImpl;
@useResult
$Res call({
 String hobby
});




}
/// @nodoc
class __$RemoveHobbyCopyWithImpl<$Res>
    implements _$RemoveHobbyCopyWith<$Res> {
  __$RemoveHobbyCopyWithImpl(this._self, this._then);

  final _RemoveHobby _self;
  final $Res Function(_RemoveHobby) _then;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? hobby = null,}) {
  return _then(_RemoveHobby(
null == hobby ? _self.hobby : hobby // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _EnterEducation implements RegisterEvent {
  const _EnterEducation(this.education);
  

 final  String education;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EnterEducationCopyWith<_EnterEducation> get copyWith => __$EnterEducationCopyWithImpl<_EnterEducation>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EnterEducation&&(identical(other.education, education) || other.education == education));
}


@override
int get hashCode => Object.hash(runtimeType,education);

@override
String toString() {
  return 'RegisterEvent.enterEducation(education: $education)';
}


}

/// @nodoc
abstract mixin class _$EnterEducationCopyWith<$Res> implements $RegisterEventCopyWith<$Res> {
  factory _$EnterEducationCopyWith(_EnterEducation value, $Res Function(_EnterEducation) _then) = __$EnterEducationCopyWithImpl;
@useResult
$Res call({
 String education
});




}
/// @nodoc
class __$EnterEducationCopyWithImpl<$Res>
    implements _$EnterEducationCopyWith<$Res> {
  __$EnterEducationCopyWithImpl(this._self, this._then);

  final _EnterEducation _self;
  final $Res Function(_EnterEducation) _then;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? education = null,}) {
  return _then(_EnterEducation(
null == education ? _self.education : education // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _EnterAccubation implements RegisterEvent {
  const _EnterAccubation(this.accubation);
  

 final  String accubation;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EnterAccubationCopyWith<_EnterAccubation> get copyWith => __$EnterAccubationCopyWithImpl<_EnterAccubation>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EnterAccubation&&(identical(other.accubation, accubation) || other.accubation == accubation));
}


@override
int get hashCode => Object.hash(runtimeType,accubation);

@override
String toString() {
  return 'RegisterEvent.enterAccubation(accubation: $accubation)';
}


}

/// @nodoc
abstract mixin class _$EnterAccubationCopyWith<$Res> implements $RegisterEventCopyWith<$Res> {
  factory _$EnterAccubationCopyWith(_EnterAccubation value, $Res Function(_EnterAccubation) _then) = __$EnterAccubationCopyWithImpl;
@useResult
$Res call({
 String accubation
});




}
/// @nodoc
class __$EnterAccubationCopyWithImpl<$Res>
    implements _$EnterAccubationCopyWith<$Res> {
  __$EnterAccubationCopyWithImpl(this._self, this._then);

  final _EnterAccubation _self;
  final $Res Function(_EnterAccubation) _then;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accubation = null,}) {
  return _then(_EnterAccubation(
null == accubation ? _self.accubation : accubation // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SkipEducation implements RegisterEvent {
  const _SkipEducation();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SkipEducation);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RegisterEvent.skipEducation()';
}


}




/// @nodoc


class _SubmitUserInfo implements RegisterEvent {
  const _SubmitUserInfo({required this.onSuccess, required this.onFailure});
  

 final  void Function() onSuccess;
 final  void Function() onFailure;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubmitUserInfoCopyWith<_SubmitUserInfo> get copyWith => __$SubmitUserInfoCopyWithImpl<_SubmitUserInfo>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubmitUserInfo&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.onFailure, onFailure) || other.onFailure == onFailure));
}


@override
int get hashCode => Object.hash(runtimeType,onSuccess,onFailure);

@override
String toString() {
  return 'RegisterEvent.subimtUserInfo(onSuccess: $onSuccess, onFailure: $onFailure)';
}


}

/// @nodoc
abstract mixin class _$SubmitUserInfoCopyWith<$Res> implements $RegisterEventCopyWith<$Res> {
  factory _$SubmitUserInfoCopyWith(_SubmitUserInfo value, $Res Function(_SubmitUserInfo) _then) = __$SubmitUserInfoCopyWithImpl;
@useResult
$Res call({
 void Function() onSuccess, void Function() onFailure
});




}
/// @nodoc
class __$SubmitUserInfoCopyWithImpl<$Res>
    implements _$SubmitUserInfoCopyWith<$Res> {
  __$SubmitUserInfoCopyWithImpl(this._self, this._then);

  final _SubmitUserInfo _self;
  final $Res Function(_SubmitUserInfo) _then;

/// Create a copy of RegisterEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? onSuccess = null,Object? onFailure = null,}) {
  return _then(_SubmitUserInfo(
onSuccess: null == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as void Function(),onFailure: null == onFailure ? _self.onFailure : onFailure // ignore: cast_nullable_to_non_nullable
as void Function(),
  ));
}


}

/// @nodoc
mixin _$RegisterState {

 bool get isNamePageButtonEnabled; bool get isImagesButtonEnabled; bool get isAvatarButtonEnabled; bool get isGenderButtonEnabled; bool get isHobbiesButtonEnabled; bool get isEducationButtonEnabled; String? get name; String get selectedAvatar; String? get dateOfBirth; String? get gender; List<String> get hobbies; String? get education; String? get accubation; int get stepIndex; List<File> get images; File? get mainImage; dynamic get didUserSkipAddingImages;
/// Create a copy of RegisterState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegisterStateCopyWith<RegisterState> get copyWith => _$RegisterStateCopyWithImpl<RegisterState>(this as RegisterState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterState&&(identical(other.isNamePageButtonEnabled, isNamePageButtonEnabled) || other.isNamePageButtonEnabled == isNamePageButtonEnabled)&&(identical(other.isImagesButtonEnabled, isImagesButtonEnabled) || other.isImagesButtonEnabled == isImagesButtonEnabled)&&(identical(other.isAvatarButtonEnabled, isAvatarButtonEnabled) || other.isAvatarButtonEnabled == isAvatarButtonEnabled)&&(identical(other.isGenderButtonEnabled, isGenderButtonEnabled) || other.isGenderButtonEnabled == isGenderButtonEnabled)&&(identical(other.isHobbiesButtonEnabled, isHobbiesButtonEnabled) || other.isHobbiesButtonEnabled == isHobbiesButtonEnabled)&&(identical(other.isEducationButtonEnabled, isEducationButtonEnabled) || other.isEducationButtonEnabled == isEducationButtonEnabled)&&(identical(other.name, name) || other.name == name)&&(identical(other.selectedAvatar, selectedAvatar) || other.selectedAvatar == selectedAvatar)&&(identical(other.dateOfBirth, dateOfBirth) || other.dateOfBirth == dateOfBirth)&&(identical(other.gender, gender) || other.gender == gender)&&const DeepCollectionEquality().equals(other.hobbies, hobbies)&&(identical(other.education, education) || other.education == education)&&(identical(other.accubation, accubation) || other.accubation == accubation)&&(identical(other.stepIndex, stepIndex) || other.stepIndex == stepIndex)&&const DeepCollectionEquality().equals(other.images, images)&&(identical(other.mainImage, mainImage) || other.mainImage == mainImage)&&const DeepCollectionEquality().equals(other.didUserSkipAddingImages, didUserSkipAddingImages));
}


@override
int get hashCode => Object.hash(runtimeType,isNamePageButtonEnabled,isImagesButtonEnabled,isAvatarButtonEnabled,isGenderButtonEnabled,isHobbiesButtonEnabled,isEducationButtonEnabled,name,selectedAvatar,dateOfBirth,gender,const DeepCollectionEquality().hash(hobbies),education,accubation,stepIndex,const DeepCollectionEquality().hash(images),mainImage,const DeepCollectionEquality().hash(didUserSkipAddingImages));

@override
String toString() {
  return 'RegisterState(isNamePageButtonEnabled: $isNamePageButtonEnabled, isImagesButtonEnabled: $isImagesButtonEnabled, isAvatarButtonEnabled: $isAvatarButtonEnabled, isGenderButtonEnabled: $isGenderButtonEnabled, isHobbiesButtonEnabled: $isHobbiesButtonEnabled, isEducationButtonEnabled: $isEducationButtonEnabled, name: $name, selectedAvatar: $selectedAvatar, dateOfBirth: $dateOfBirth, gender: $gender, hobbies: $hobbies, education: $education, accubation: $accubation, stepIndex: $stepIndex, images: $images, mainImage: $mainImage, didUserSkipAddingImages: $didUserSkipAddingImages)';
}


}

/// @nodoc
abstract mixin class $RegisterStateCopyWith<$Res>  {
  factory $RegisterStateCopyWith(RegisterState value, $Res Function(RegisterState) _then) = _$RegisterStateCopyWithImpl;
@useResult
$Res call({
 bool isNamePageButtonEnabled, bool isImagesButtonEnabled, bool isAvatarButtonEnabled, bool isGenderButtonEnabled, bool isHobbiesButtonEnabled, bool isEducationButtonEnabled, String? name, String selectedAvatar, String? dateOfBirth, String? gender, List<String> hobbies, String? education, String? accubation, int stepIndex, List<File> images, File? mainImage, dynamic didUserSkipAddingImages
});




}
/// @nodoc
class _$RegisterStateCopyWithImpl<$Res>
    implements $RegisterStateCopyWith<$Res> {
  _$RegisterStateCopyWithImpl(this._self, this._then);

  final RegisterState _self;
  final $Res Function(RegisterState) _then;

/// Create a copy of RegisterState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isNamePageButtonEnabled = null,Object? isImagesButtonEnabled = null,Object? isAvatarButtonEnabled = null,Object? isGenderButtonEnabled = null,Object? isHobbiesButtonEnabled = null,Object? isEducationButtonEnabled = null,Object? name = freezed,Object? selectedAvatar = null,Object? dateOfBirth = freezed,Object? gender = freezed,Object? hobbies = null,Object? education = freezed,Object? accubation = freezed,Object? stepIndex = null,Object? images = null,Object? mainImage = freezed,Object? didUserSkipAddingImages = freezed,}) {
  return _then(_self.copyWith(
isNamePageButtonEnabled: null == isNamePageButtonEnabled ? _self.isNamePageButtonEnabled : isNamePageButtonEnabled // ignore: cast_nullable_to_non_nullable
as bool,isImagesButtonEnabled: null == isImagesButtonEnabled ? _self.isImagesButtonEnabled : isImagesButtonEnabled // ignore: cast_nullable_to_non_nullable
as bool,isAvatarButtonEnabled: null == isAvatarButtonEnabled ? _self.isAvatarButtonEnabled : isAvatarButtonEnabled // ignore: cast_nullable_to_non_nullable
as bool,isGenderButtonEnabled: null == isGenderButtonEnabled ? _self.isGenderButtonEnabled : isGenderButtonEnabled // ignore: cast_nullable_to_non_nullable
as bool,isHobbiesButtonEnabled: null == isHobbiesButtonEnabled ? _self.isHobbiesButtonEnabled : isHobbiesButtonEnabled // ignore: cast_nullable_to_non_nullable
as bool,isEducationButtonEnabled: null == isEducationButtonEnabled ? _self.isEducationButtonEnabled : isEducationButtonEnabled // ignore: cast_nullable_to_non_nullable
as bool,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,selectedAvatar: null == selectedAvatar ? _self.selectedAvatar : selectedAvatar // ignore: cast_nullable_to_non_nullable
as String,dateOfBirth: freezed == dateOfBirth ? _self.dateOfBirth : dateOfBirth // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,hobbies: null == hobbies ? _self.hobbies : hobbies // ignore: cast_nullable_to_non_nullable
as List<String>,education: freezed == education ? _self.education : education // ignore: cast_nullable_to_non_nullable
as String?,accubation: freezed == accubation ? _self.accubation : accubation // ignore: cast_nullable_to_non_nullable
as String?,stepIndex: null == stepIndex ? _self.stepIndex : stepIndex // ignore: cast_nullable_to_non_nullable
as int,images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as List<File>,mainImage: freezed == mainImage ? _self.mainImage : mainImage // ignore: cast_nullable_to_non_nullable
as File?,didUserSkipAddingImages: freezed == didUserSkipAddingImages ? _self.didUserSkipAddingImages : didUserSkipAddingImages // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}

}


/// Adds pattern-matching-related methods to [RegisterState].
extension RegisterStatePatterns on RegisterState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RegisterState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RegisterState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RegisterState value)  $default,){
final _that = this;
switch (_that) {
case _RegisterState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RegisterState value)?  $default,){
final _that = this;
switch (_that) {
case _RegisterState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isNamePageButtonEnabled,  bool isImagesButtonEnabled,  bool isAvatarButtonEnabled,  bool isGenderButtonEnabled,  bool isHobbiesButtonEnabled,  bool isEducationButtonEnabled,  String? name,  String selectedAvatar,  String? dateOfBirth,  String? gender,  List<String> hobbies,  String? education,  String? accubation,  int stepIndex,  List<File> images,  File? mainImage,  dynamic didUserSkipAddingImages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RegisterState() when $default != null:
return $default(_that.isNamePageButtonEnabled,_that.isImagesButtonEnabled,_that.isAvatarButtonEnabled,_that.isGenderButtonEnabled,_that.isHobbiesButtonEnabled,_that.isEducationButtonEnabled,_that.name,_that.selectedAvatar,_that.dateOfBirth,_that.gender,_that.hobbies,_that.education,_that.accubation,_that.stepIndex,_that.images,_that.mainImage,_that.didUserSkipAddingImages);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isNamePageButtonEnabled,  bool isImagesButtonEnabled,  bool isAvatarButtonEnabled,  bool isGenderButtonEnabled,  bool isHobbiesButtonEnabled,  bool isEducationButtonEnabled,  String? name,  String selectedAvatar,  String? dateOfBirth,  String? gender,  List<String> hobbies,  String? education,  String? accubation,  int stepIndex,  List<File> images,  File? mainImage,  dynamic didUserSkipAddingImages)  $default,) {final _that = this;
switch (_that) {
case _RegisterState():
return $default(_that.isNamePageButtonEnabled,_that.isImagesButtonEnabled,_that.isAvatarButtonEnabled,_that.isGenderButtonEnabled,_that.isHobbiesButtonEnabled,_that.isEducationButtonEnabled,_that.name,_that.selectedAvatar,_that.dateOfBirth,_that.gender,_that.hobbies,_that.education,_that.accubation,_that.stepIndex,_that.images,_that.mainImage,_that.didUserSkipAddingImages);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isNamePageButtonEnabled,  bool isImagesButtonEnabled,  bool isAvatarButtonEnabled,  bool isGenderButtonEnabled,  bool isHobbiesButtonEnabled,  bool isEducationButtonEnabled,  String? name,  String selectedAvatar,  String? dateOfBirth,  String? gender,  List<String> hobbies,  String? education,  String? accubation,  int stepIndex,  List<File> images,  File? mainImage,  dynamic didUserSkipAddingImages)?  $default,) {final _that = this;
switch (_that) {
case _RegisterState() when $default != null:
return $default(_that.isNamePageButtonEnabled,_that.isImagesButtonEnabled,_that.isAvatarButtonEnabled,_that.isGenderButtonEnabled,_that.isHobbiesButtonEnabled,_that.isEducationButtonEnabled,_that.name,_that.selectedAvatar,_that.dateOfBirth,_that.gender,_that.hobbies,_that.education,_that.accubation,_that.stepIndex,_that.images,_that.mainImage,_that.didUserSkipAddingImages);case _:
  return null;

}
}

}

/// @nodoc


class _RegisterState implements RegisterState {
  const _RegisterState({this.isNamePageButtonEnabled = false, this.isImagesButtonEnabled = false, this.isAvatarButtonEnabled = false, this.isGenderButtonEnabled = false, this.isHobbiesButtonEnabled = false, this.isEducationButtonEnabled = false, this.name, this.selectedAvatar = 'None', this.dateOfBirth, this.gender, final  List<String> hobbies = const [], this.education, this.accubation, this.stepIndex = 0, final  List<File> images = const [], this.mainImage, this.didUserSkipAddingImages = false}): _hobbies = hobbies,_images = images;
  

@override@JsonKey() final  bool isNamePageButtonEnabled;
@override@JsonKey() final  bool isImagesButtonEnabled;
@override@JsonKey() final  bool isAvatarButtonEnabled;
@override@JsonKey() final  bool isGenderButtonEnabled;
@override@JsonKey() final  bool isHobbiesButtonEnabled;
@override@JsonKey() final  bool isEducationButtonEnabled;
@override final  String? name;
@override@JsonKey() final  String selectedAvatar;
@override final  String? dateOfBirth;
@override final  String? gender;
 final  List<String> _hobbies;
@override@JsonKey() List<String> get hobbies {
  if (_hobbies is EqualUnmodifiableListView) return _hobbies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_hobbies);
}

@override final  String? education;
@override final  String? accubation;
@override@JsonKey() final  int stepIndex;
 final  List<File> _images;
@override@JsonKey() List<File> get images {
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_images);
}

@override final  File? mainImage;
@override@JsonKey() final  dynamic didUserSkipAddingImages;

/// Create a copy of RegisterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegisterStateCopyWith<_RegisterState> get copyWith => __$RegisterStateCopyWithImpl<_RegisterState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegisterState&&(identical(other.isNamePageButtonEnabled, isNamePageButtonEnabled) || other.isNamePageButtonEnabled == isNamePageButtonEnabled)&&(identical(other.isImagesButtonEnabled, isImagesButtonEnabled) || other.isImagesButtonEnabled == isImagesButtonEnabled)&&(identical(other.isAvatarButtonEnabled, isAvatarButtonEnabled) || other.isAvatarButtonEnabled == isAvatarButtonEnabled)&&(identical(other.isGenderButtonEnabled, isGenderButtonEnabled) || other.isGenderButtonEnabled == isGenderButtonEnabled)&&(identical(other.isHobbiesButtonEnabled, isHobbiesButtonEnabled) || other.isHobbiesButtonEnabled == isHobbiesButtonEnabled)&&(identical(other.isEducationButtonEnabled, isEducationButtonEnabled) || other.isEducationButtonEnabled == isEducationButtonEnabled)&&(identical(other.name, name) || other.name == name)&&(identical(other.selectedAvatar, selectedAvatar) || other.selectedAvatar == selectedAvatar)&&(identical(other.dateOfBirth, dateOfBirth) || other.dateOfBirth == dateOfBirth)&&(identical(other.gender, gender) || other.gender == gender)&&const DeepCollectionEquality().equals(other._hobbies, _hobbies)&&(identical(other.education, education) || other.education == education)&&(identical(other.accubation, accubation) || other.accubation == accubation)&&(identical(other.stepIndex, stepIndex) || other.stepIndex == stepIndex)&&const DeepCollectionEquality().equals(other._images, _images)&&(identical(other.mainImage, mainImage) || other.mainImage == mainImage)&&const DeepCollectionEquality().equals(other.didUserSkipAddingImages, didUserSkipAddingImages));
}


@override
int get hashCode => Object.hash(runtimeType,isNamePageButtonEnabled,isImagesButtonEnabled,isAvatarButtonEnabled,isGenderButtonEnabled,isHobbiesButtonEnabled,isEducationButtonEnabled,name,selectedAvatar,dateOfBirth,gender,const DeepCollectionEquality().hash(_hobbies),education,accubation,stepIndex,const DeepCollectionEquality().hash(_images),mainImage,const DeepCollectionEquality().hash(didUserSkipAddingImages));

@override
String toString() {
  return 'RegisterState(isNamePageButtonEnabled: $isNamePageButtonEnabled, isImagesButtonEnabled: $isImagesButtonEnabled, isAvatarButtonEnabled: $isAvatarButtonEnabled, isGenderButtonEnabled: $isGenderButtonEnabled, isHobbiesButtonEnabled: $isHobbiesButtonEnabled, isEducationButtonEnabled: $isEducationButtonEnabled, name: $name, selectedAvatar: $selectedAvatar, dateOfBirth: $dateOfBirth, gender: $gender, hobbies: $hobbies, education: $education, accubation: $accubation, stepIndex: $stepIndex, images: $images, mainImage: $mainImage, didUserSkipAddingImages: $didUserSkipAddingImages)';
}


}

/// @nodoc
abstract mixin class _$RegisterStateCopyWith<$Res> implements $RegisterStateCopyWith<$Res> {
  factory _$RegisterStateCopyWith(_RegisterState value, $Res Function(_RegisterState) _then) = __$RegisterStateCopyWithImpl;
@override @useResult
$Res call({
 bool isNamePageButtonEnabled, bool isImagesButtonEnabled, bool isAvatarButtonEnabled, bool isGenderButtonEnabled, bool isHobbiesButtonEnabled, bool isEducationButtonEnabled, String? name, String selectedAvatar, String? dateOfBirth, String? gender, List<String> hobbies, String? education, String? accubation, int stepIndex, List<File> images, File? mainImage, dynamic didUserSkipAddingImages
});




}
/// @nodoc
class __$RegisterStateCopyWithImpl<$Res>
    implements _$RegisterStateCopyWith<$Res> {
  __$RegisterStateCopyWithImpl(this._self, this._then);

  final _RegisterState _self;
  final $Res Function(_RegisterState) _then;

/// Create a copy of RegisterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isNamePageButtonEnabled = null,Object? isImagesButtonEnabled = null,Object? isAvatarButtonEnabled = null,Object? isGenderButtonEnabled = null,Object? isHobbiesButtonEnabled = null,Object? isEducationButtonEnabled = null,Object? name = freezed,Object? selectedAvatar = null,Object? dateOfBirth = freezed,Object? gender = freezed,Object? hobbies = null,Object? education = freezed,Object? accubation = freezed,Object? stepIndex = null,Object? images = null,Object? mainImage = freezed,Object? didUserSkipAddingImages = freezed,}) {
  return _then(_RegisterState(
isNamePageButtonEnabled: null == isNamePageButtonEnabled ? _self.isNamePageButtonEnabled : isNamePageButtonEnabled // ignore: cast_nullable_to_non_nullable
as bool,isImagesButtonEnabled: null == isImagesButtonEnabled ? _self.isImagesButtonEnabled : isImagesButtonEnabled // ignore: cast_nullable_to_non_nullable
as bool,isAvatarButtonEnabled: null == isAvatarButtonEnabled ? _self.isAvatarButtonEnabled : isAvatarButtonEnabled // ignore: cast_nullable_to_non_nullable
as bool,isGenderButtonEnabled: null == isGenderButtonEnabled ? _self.isGenderButtonEnabled : isGenderButtonEnabled // ignore: cast_nullable_to_non_nullable
as bool,isHobbiesButtonEnabled: null == isHobbiesButtonEnabled ? _self.isHobbiesButtonEnabled : isHobbiesButtonEnabled // ignore: cast_nullable_to_non_nullable
as bool,isEducationButtonEnabled: null == isEducationButtonEnabled ? _self.isEducationButtonEnabled : isEducationButtonEnabled // ignore: cast_nullable_to_non_nullable
as bool,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,selectedAvatar: null == selectedAvatar ? _self.selectedAvatar : selectedAvatar // ignore: cast_nullable_to_non_nullable
as String,dateOfBirth: freezed == dateOfBirth ? _self.dateOfBirth : dateOfBirth // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,hobbies: null == hobbies ? _self._hobbies : hobbies // ignore: cast_nullable_to_non_nullable
as List<String>,education: freezed == education ? _self.education : education // ignore: cast_nullable_to_non_nullable
as String?,accubation: freezed == accubation ? _self.accubation : accubation // ignore: cast_nullable_to_non_nullable
as String?,stepIndex: null == stepIndex ? _self.stepIndex : stepIndex // ignore: cast_nullable_to_non_nullable
as int,images: null == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<File>,mainImage: freezed == mainImage ? _self.mainImage : mainImage // ignore: cast_nullable_to_non_nullable
as File?,didUserSkipAddingImages: freezed == didUserSkipAddingImages ? _self.didUserSkipAddingImages : didUserSkipAddingImages // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}

// dart format on
