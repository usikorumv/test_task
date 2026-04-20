// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'detail_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DetailEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DetailEvent()';
}


}

/// @nodoc
class $DetailEventCopyWith<$Res>  {
$DetailEventCopyWith(DetailEvent _, $Res Function(DetailEvent) __);
}


/// Adds pattern-matching-related methods to [DetailEvent].
extension DetailEventPatterns on DetailEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _FavoriteToggled value)?  favoriteToggled,TResult Function( _FavoriteIdsUpdated value)?  favoriteIdsUpdated,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _FavoriteToggled() when favoriteToggled != null:
return favoriteToggled(_that);case _FavoriteIdsUpdated() when favoriteIdsUpdated != null:
return favoriteIdsUpdated(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _FavoriteToggled value)  favoriteToggled,required TResult Function( _FavoriteIdsUpdated value)  favoriteIdsUpdated,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _FavoriteToggled():
return favoriteToggled(_that);case _FavoriteIdsUpdated():
return favoriteIdsUpdated(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _FavoriteToggled value)?  favoriteToggled,TResult? Function( _FavoriteIdsUpdated value)?  favoriteIdsUpdated,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _FavoriteToggled() when favoriteToggled != null:
return favoriteToggled(_that);case _FavoriteIdsUpdated() when favoriteIdsUpdated != null:
return favoriteIdsUpdated(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  favoriteToggled,TResult Function( Set<String> ids)?  favoriteIdsUpdated,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _FavoriteToggled() when favoriteToggled != null:
return favoriteToggled();case _FavoriteIdsUpdated() when favoriteIdsUpdated != null:
return favoriteIdsUpdated(_that.ids);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  favoriteToggled,required TResult Function( Set<String> ids)  favoriteIdsUpdated,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _FavoriteToggled():
return favoriteToggled();case _FavoriteIdsUpdated():
return favoriteIdsUpdated(_that.ids);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  favoriteToggled,TResult? Function( Set<String> ids)?  favoriteIdsUpdated,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _FavoriteToggled() when favoriteToggled != null:
return favoriteToggled();case _FavoriteIdsUpdated() when favoriteIdsUpdated != null:
return favoriteIdsUpdated(_that.ids);case _:
  return null;

}
}

}

/// @nodoc


class _Started implements DetailEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DetailEvent.started()';
}


}




/// @nodoc


class _FavoriteToggled implements DetailEvent {
  const _FavoriteToggled();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FavoriteToggled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DetailEvent.favoriteToggled()';
}


}




/// @nodoc


class _FavoriteIdsUpdated implements DetailEvent {
  const _FavoriteIdsUpdated(final  Set<String> ids): _ids = ids;
  

 final  Set<String> _ids;
 Set<String> get ids {
  if (_ids is EqualUnmodifiableSetView) return _ids;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_ids);
}


/// Create a copy of DetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavoriteIdsUpdatedCopyWith<_FavoriteIdsUpdated> get copyWith => __$FavoriteIdsUpdatedCopyWithImpl<_FavoriteIdsUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FavoriteIdsUpdated&&const DeepCollectionEquality().equals(other._ids, _ids));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_ids));

@override
String toString() {
  return 'DetailEvent.favoriteIdsUpdated(ids: $ids)';
}


}

/// @nodoc
abstract mixin class _$FavoriteIdsUpdatedCopyWith<$Res> implements $DetailEventCopyWith<$Res> {
  factory _$FavoriteIdsUpdatedCopyWith(_FavoriteIdsUpdated value, $Res Function(_FavoriteIdsUpdated) _then) = __$FavoriteIdsUpdatedCopyWithImpl;
@useResult
$Res call({
 Set<String> ids
});




}
/// @nodoc
class __$FavoriteIdsUpdatedCopyWithImpl<$Res>
    implements _$FavoriteIdsUpdatedCopyWith<$Res> {
  __$FavoriteIdsUpdatedCopyWithImpl(this._self, this._then);

  final _FavoriteIdsUpdated _self;
  final $Res Function(_FavoriteIdsUpdated) _then;

/// Create a copy of DetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? ids = null,}) {
  return _then(_FavoriteIdsUpdated(
null == ids ? _self._ids : ids // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}


}

/// @nodoc
mixin _$DetailState {

 String get newsId; bool get isFavorite; String? get errorMessage;
/// Create a copy of DetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetailStateCopyWith<DetailState> get copyWith => _$DetailStateCopyWithImpl<DetailState>(this as DetailState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailState&&(identical(other.newsId, newsId) || other.newsId == newsId)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,newsId,isFavorite,errorMessage);

@override
String toString() {
  return 'DetailState(newsId: $newsId, isFavorite: $isFavorite, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $DetailStateCopyWith<$Res>  {
  factory $DetailStateCopyWith(DetailState value, $Res Function(DetailState) _then) = _$DetailStateCopyWithImpl;
@useResult
$Res call({
 String newsId, bool isFavorite, String? errorMessage
});




}
/// @nodoc
class _$DetailStateCopyWithImpl<$Res>
    implements $DetailStateCopyWith<$Res> {
  _$DetailStateCopyWithImpl(this._self, this._then);

  final DetailState _self;
  final $Res Function(DetailState) _then;

/// Create a copy of DetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? newsId = null,Object? isFavorite = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
newsId: null == newsId ? _self.newsId : newsId // ignore: cast_nullable_to_non_nullable
as String,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DetailState].
extension DetailStatePatterns on DetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DetailState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DetailState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DetailState value)  $default,){
final _that = this;
switch (_that) {
case _DetailState():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DetailState value)?  $default,){
final _that = this;
switch (_that) {
case _DetailState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String newsId,  bool isFavorite,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DetailState() when $default != null:
return $default(_that.newsId,_that.isFavorite,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String newsId,  bool isFavorite,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _DetailState():
return $default(_that.newsId,_that.isFavorite,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String newsId,  bool isFavorite,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _DetailState() when $default != null:
return $default(_that.newsId,_that.isFavorite,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _DetailState implements DetailState {
  const _DetailState({required this.newsId, this.isFavorite = false, this.errorMessage});
  

@override final  String newsId;
@override@JsonKey() final  bool isFavorite;
@override final  String? errorMessage;

/// Create a copy of DetailState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DetailStateCopyWith<_DetailState> get copyWith => __$DetailStateCopyWithImpl<_DetailState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DetailState&&(identical(other.newsId, newsId) || other.newsId == newsId)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,newsId,isFavorite,errorMessage);

@override
String toString() {
  return 'DetailState(newsId: $newsId, isFavorite: $isFavorite, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$DetailStateCopyWith<$Res> implements $DetailStateCopyWith<$Res> {
  factory _$DetailStateCopyWith(_DetailState value, $Res Function(_DetailState) _then) = __$DetailStateCopyWithImpl;
@override @useResult
$Res call({
 String newsId, bool isFavorite, String? errorMessage
});




}
/// @nodoc
class __$DetailStateCopyWithImpl<$Res>
    implements _$DetailStateCopyWith<$Res> {
  __$DetailStateCopyWithImpl(this._self, this._then);

  final _DetailState _self;
  final $Res Function(_DetailState) _then;

/// Create a copy of DetailState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? newsId = null,Object? isFavorite = null,Object? errorMessage = freezed,}) {
  return _then(_DetailState(
newsId: null == newsId ? _self.newsId : newsId // ignore: cast_nullable_to_non_nullable
as String,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
