// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'favorites_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FavoritesEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavoritesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FavoritesEvent()';
}


}

/// @nodoc
class $FavoritesEventCopyWith<$Res>  {
$FavoritesEventCopyWith(FavoritesEvent _, $Res Function(FavoritesEvent) __);
}


/// Adds pattern-matching-related methods to [FavoritesEvent].
extension FavoritesEventPatterns on FavoritesEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _FavoriteNewsUpdated value)?  favoriteNewsUpdated,TResult Function( _FavoriteIdsUpdated value)?  favoriteIdsUpdated,TResult Function( _FavoriteToggled value)?  favoriteToggled,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _FavoriteNewsUpdated() when favoriteNewsUpdated != null:
return favoriteNewsUpdated(_that);case _FavoriteIdsUpdated() when favoriteIdsUpdated != null:
return favoriteIdsUpdated(_that);case _FavoriteToggled() when favoriteToggled != null:
return favoriteToggled(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _FavoriteNewsUpdated value)  favoriteNewsUpdated,required TResult Function( _FavoriteIdsUpdated value)  favoriteIdsUpdated,required TResult Function( _FavoriteToggled value)  favoriteToggled,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _FavoriteNewsUpdated():
return favoriteNewsUpdated(_that);case _FavoriteIdsUpdated():
return favoriteIdsUpdated(_that);case _FavoriteToggled():
return favoriteToggled(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _FavoriteNewsUpdated value)?  favoriteNewsUpdated,TResult? Function( _FavoriteIdsUpdated value)?  favoriteIdsUpdated,TResult? Function( _FavoriteToggled value)?  favoriteToggled,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _FavoriteNewsUpdated() when favoriteNewsUpdated != null:
return favoriteNewsUpdated(_that);case _FavoriteIdsUpdated() when favoriteIdsUpdated != null:
return favoriteIdsUpdated(_that);case _FavoriteToggled() when favoriteToggled != null:
return favoriteToggled(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( List<News> items)?  favoriteNewsUpdated,TResult Function( Set<String> ids)?  favoriteIdsUpdated,TResult Function( String newsId)?  favoriteToggled,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _FavoriteNewsUpdated() when favoriteNewsUpdated != null:
return favoriteNewsUpdated(_that.items);case _FavoriteIdsUpdated() when favoriteIdsUpdated != null:
return favoriteIdsUpdated(_that.ids);case _FavoriteToggled() when favoriteToggled != null:
return favoriteToggled(_that.newsId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( List<News> items)  favoriteNewsUpdated,required TResult Function( Set<String> ids)  favoriteIdsUpdated,required TResult Function( String newsId)  favoriteToggled,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _FavoriteNewsUpdated():
return favoriteNewsUpdated(_that.items);case _FavoriteIdsUpdated():
return favoriteIdsUpdated(_that.ids);case _FavoriteToggled():
return favoriteToggled(_that.newsId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( List<News> items)?  favoriteNewsUpdated,TResult? Function( Set<String> ids)?  favoriteIdsUpdated,TResult? Function( String newsId)?  favoriteToggled,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _FavoriteNewsUpdated() when favoriteNewsUpdated != null:
return favoriteNewsUpdated(_that.items);case _FavoriteIdsUpdated() when favoriteIdsUpdated != null:
return favoriteIdsUpdated(_that.ids);case _FavoriteToggled() when favoriteToggled != null:
return favoriteToggled(_that.newsId);case _:
  return null;

}
}

}

/// @nodoc


class _Started implements FavoritesEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FavoritesEvent.started()';
}


}




/// @nodoc


class _FavoriteNewsUpdated implements FavoritesEvent {
  const _FavoriteNewsUpdated(final  List<News> items): _items = items;
  

 final  List<News> _items;
 List<News> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of FavoritesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavoriteNewsUpdatedCopyWith<_FavoriteNewsUpdated> get copyWith => __$FavoriteNewsUpdatedCopyWithImpl<_FavoriteNewsUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FavoriteNewsUpdated&&const DeepCollectionEquality().equals(other._items, _items));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'FavoritesEvent.favoriteNewsUpdated(items: $items)';
}


}

/// @nodoc
abstract mixin class _$FavoriteNewsUpdatedCopyWith<$Res> implements $FavoritesEventCopyWith<$Res> {
  factory _$FavoriteNewsUpdatedCopyWith(_FavoriteNewsUpdated value, $Res Function(_FavoriteNewsUpdated) _then) = __$FavoriteNewsUpdatedCopyWithImpl;
@useResult
$Res call({
 List<News> items
});




}
/// @nodoc
class __$FavoriteNewsUpdatedCopyWithImpl<$Res>
    implements _$FavoriteNewsUpdatedCopyWith<$Res> {
  __$FavoriteNewsUpdatedCopyWithImpl(this._self, this._then);

  final _FavoriteNewsUpdated _self;
  final $Res Function(_FavoriteNewsUpdated) _then;

/// Create a copy of FavoritesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? items = null,}) {
  return _then(_FavoriteNewsUpdated(
null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<News>,
  ));
}


}

/// @nodoc


class _FavoriteIdsUpdated implements FavoritesEvent {
  const _FavoriteIdsUpdated(final  Set<String> ids): _ids = ids;
  

 final  Set<String> _ids;
 Set<String> get ids {
  if (_ids is EqualUnmodifiableSetView) return _ids;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_ids);
}


/// Create a copy of FavoritesEvent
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
  return 'FavoritesEvent.favoriteIdsUpdated(ids: $ids)';
}


}

/// @nodoc
abstract mixin class _$FavoriteIdsUpdatedCopyWith<$Res> implements $FavoritesEventCopyWith<$Res> {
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

/// Create a copy of FavoritesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? ids = null,}) {
  return _then(_FavoriteIdsUpdated(
null == ids ? _self._ids : ids // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}


}

/// @nodoc


class _FavoriteToggled implements FavoritesEvent {
  const _FavoriteToggled(this.newsId);
  

 final  String newsId;

/// Create a copy of FavoritesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavoriteToggledCopyWith<_FavoriteToggled> get copyWith => __$FavoriteToggledCopyWithImpl<_FavoriteToggled>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FavoriteToggled&&(identical(other.newsId, newsId) || other.newsId == newsId));
}


@override
int get hashCode => Object.hash(runtimeType,newsId);

@override
String toString() {
  return 'FavoritesEvent.favoriteToggled(newsId: $newsId)';
}


}

/// @nodoc
abstract mixin class _$FavoriteToggledCopyWith<$Res> implements $FavoritesEventCopyWith<$Res> {
  factory _$FavoriteToggledCopyWith(_FavoriteToggled value, $Res Function(_FavoriteToggled) _then) = __$FavoriteToggledCopyWithImpl;
@useResult
$Res call({
 String newsId
});




}
/// @nodoc
class __$FavoriteToggledCopyWithImpl<$Res>
    implements _$FavoriteToggledCopyWith<$Res> {
  __$FavoriteToggledCopyWithImpl(this._self, this._then);

  final _FavoriteToggled _self;
  final $Res Function(_FavoriteToggled) _then;

/// Create a copy of FavoritesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? newsId = null,}) {
  return _then(_FavoriteToggled(
null == newsId ? _self.newsId : newsId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$FavoritesState {

 List<News> get favorites; Set<String> get favoriteIds; bool get isLoading; String? get errorMessage;
/// Create a copy of FavoritesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavoritesStateCopyWith<FavoritesState> get copyWith => _$FavoritesStateCopyWithImpl<FavoritesState>(this as FavoritesState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavoritesState&&const DeepCollectionEquality().equals(other.favorites, favorites)&&const DeepCollectionEquality().equals(other.favoriteIds, favoriteIds)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(favorites),const DeepCollectionEquality().hash(favoriteIds),isLoading,errorMessage);

@override
String toString() {
  return 'FavoritesState(favorites: $favorites, favoriteIds: $favoriteIds, isLoading: $isLoading, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $FavoritesStateCopyWith<$Res>  {
  factory $FavoritesStateCopyWith(FavoritesState value, $Res Function(FavoritesState) _then) = _$FavoritesStateCopyWithImpl;
@useResult
$Res call({
 List<News> favorites, Set<String> favoriteIds, bool isLoading, String? errorMessage
});




}
/// @nodoc
class _$FavoritesStateCopyWithImpl<$Res>
    implements $FavoritesStateCopyWith<$Res> {
  _$FavoritesStateCopyWithImpl(this._self, this._then);

  final FavoritesState _self;
  final $Res Function(FavoritesState) _then;

/// Create a copy of FavoritesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? favorites = null,Object? favoriteIds = null,Object? isLoading = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
favorites: null == favorites ? _self.favorites : favorites // ignore: cast_nullable_to_non_nullable
as List<News>,favoriteIds: null == favoriteIds ? _self.favoriteIds : favoriteIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FavoritesState].
extension FavoritesStatePatterns on FavoritesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FavoritesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FavoritesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FavoritesState value)  $default,){
final _that = this;
switch (_that) {
case _FavoritesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FavoritesState value)?  $default,){
final _that = this;
switch (_that) {
case _FavoritesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<News> favorites,  Set<String> favoriteIds,  bool isLoading,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FavoritesState() when $default != null:
return $default(_that.favorites,_that.favoriteIds,_that.isLoading,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<News> favorites,  Set<String> favoriteIds,  bool isLoading,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _FavoritesState():
return $default(_that.favorites,_that.favoriteIds,_that.isLoading,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<News> favorites,  Set<String> favoriteIds,  bool isLoading,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _FavoritesState() when $default != null:
return $default(_that.favorites,_that.favoriteIds,_that.isLoading,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _FavoritesState implements FavoritesState {
  const _FavoritesState({final  List<News> favorites = const <News>[], final  Set<String> favoriteIds = const <String>{}, this.isLoading = true, this.errorMessage}): _favorites = favorites,_favoriteIds = favoriteIds;
  

 final  List<News> _favorites;
@override@JsonKey() List<News> get favorites {
  if (_favorites is EqualUnmodifiableListView) return _favorites;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_favorites);
}

 final  Set<String> _favoriteIds;
@override@JsonKey() Set<String> get favoriteIds {
  if (_favoriteIds is EqualUnmodifiableSetView) return _favoriteIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_favoriteIds);
}

@override@JsonKey() final  bool isLoading;
@override final  String? errorMessage;

/// Create a copy of FavoritesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavoritesStateCopyWith<_FavoritesState> get copyWith => __$FavoritesStateCopyWithImpl<_FavoritesState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FavoritesState&&const DeepCollectionEquality().equals(other._favorites, _favorites)&&const DeepCollectionEquality().equals(other._favoriteIds, _favoriteIds)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_favorites),const DeepCollectionEquality().hash(_favoriteIds),isLoading,errorMessage);

@override
String toString() {
  return 'FavoritesState(favorites: $favorites, favoriteIds: $favoriteIds, isLoading: $isLoading, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$FavoritesStateCopyWith<$Res> implements $FavoritesStateCopyWith<$Res> {
  factory _$FavoritesStateCopyWith(_FavoritesState value, $Res Function(_FavoritesState) _then) = __$FavoritesStateCopyWithImpl;
@override @useResult
$Res call({
 List<News> favorites, Set<String> favoriteIds, bool isLoading, String? errorMessage
});




}
/// @nodoc
class __$FavoritesStateCopyWithImpl<$Res>
    implements _$FavoritesStateCopyWith<$Res> {
  __$FavoritesStateCopyWithImpl(this._self, this._then);

  final _FavoritesState _self;
  final $Res Function(_FavoritesState) _then;

/// Create a copy of FavoritesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? favorites = null,Object? favoriteIds = null,Object? isLoading = null,Object? errorMessage = freezed,}) {
  return _then(_FavoritesState(
favorites: null == favorites ? _self._favorites : favorites // ignore: cast_nullable_to_non_nullable
as List<News>,favoriteIds: null == favoriteIds ? _self._favoriteIds : favoriteIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
