// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'overview_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OverviewEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OverviewEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OverviewEvent()';
}


}

/// @nodoc
class $OverviewEventCopyWith<$Res>  {
$OverviewEventCopyWith(OverviewEvent _, $Res Function(OverviewEvent) __);
}


/// Adds pattern-matching-related methods to [OverviewEvent].
extension OverviewEventPatterns on OverviewEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _Refreshed value)?  refreshed,TResult Function( _SearchQueryChanged value)?  searchQueryChanged,TResult Function( _CategorySelected value)?  categorySelected,TResult Function( _LoadRequested value)?  loadRequested,TResult Function( _FavoriteToggled value)?  favoriteToggled,TResult Function( _FavoriteIdsUpdated value)?  favoriteIdsUpdated,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _Refreshed() when refreshed != null:
return refreshed(_that);case _SearchQueryChanged() when searchQueryChanged != null:
return searchQueryChanged(_that);case _CategorySelected() when categorySelected != null:
return categorySelected(_that);case _LoadRequested() when loadRequested != null:
return loadRequested(_that);case _FavoriteToggled() when favoriteToggled != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _Refreshed value)  refreshed,required TResult Function( _SearchQueryChanged value)  searchQueryChanged,required TResult Function( _CategorySelected value)  categorySelected,required TResult Function( _LoadRequested value)  loadRequested,required TResult Function( _FavoriteToggled value)  favoriteToggled,required TResult Function( _FavoriteIdsUpdated value)  favoriteIdsUpdated,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _Refreshed():
return refreshed(_that);case _SearchQueryChanged():
return searchQueryChanged(_that);case _CategorySelected():
return categorySelected(_that);case _LoadRequested():
return loadRequested(_that);case _FavoriteToggled():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _Refreshed value)?  refreshed,TResult? Function( _SearchQueryChanged value)?  searchQueryChanged,TResult? Function( _CategorySelected value)?  categorySelected,TResult? Function( _LoadRequested value)?  loadRequested,TResult? Function( _FavoriteToggled value)?  favoriteToggled,TResult? Function( _FavoriteIdsUpdated value)?  favoriteIdsUpdated,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _Refreshed() when refreshed != null:
return refreshed(_that);case _SearchQueryChanged() when searchQueryChanged != null:
return searchQueryChanged(_that);case _CategorySelected() when categorySelected != null:
return categorySelected(_that);case _LoadRequested() when loadRequested != null:
return loadRequested(_that);case _FavoriteToggled() when favoriteToggled != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshed,TResult Function( String query)?  searchQueryChanged,TResult Function( NewsCategoryEnum? category)?  categorySelected,TResult Function( NewsCategoryEnum? category,  String query,  bool withLoading)?  loadRequested,TResult Function( String newsId)?  favoriteToggled,TResult Function( Set<String> ids)?  favoriteIdsUpdated,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _Refreshed() when refreshed != null:
return refreshed();case _SearchQueryChanged() when searchQueryChanged != null:
return searchQueryChanged(_that.query);case _CategorySelected() when categorySelected != null:
return categorySelected(_that.category);case _LoadRequested() when loadRequested != null:
return loadRequested(_that.category,_that.query,_that.withLoading);case _FavoriteToggled() when favoriteToggled != null:
return favoriteToggled(_that.newsId);case _FavoriteIdsUpdated() when favoriteIdsUpdated != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshed,required TResult Function( String query)  searchQueryChanged,required TResult Function( NewsCategoryEnum? category)  categorySelected,required TResult Function( NewsCategoryEnum? category,  String query,  bool withLoading)  loadRequested,required TResult Function( String newsId)  favoriteToggled,required TResult Function( Set<String> ids)  favoriteIdsUpdated,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _Refreshed():
return refreshed();case _SearchQueryChanged():
return searchQueryChanged(_that.query);case _CategorySelected():
return categorySelected(_that.category);case _LoadRequested():
return loadRequested(_that.category,_that.query,_that.withLoading);case _FavoriteToggled():
return favoriteToggled(_that.newsId);case _FavoriteIdsUpdated():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshed,TResult? Function( String query)?  searchQueryChanged,TResult? Function( NewsCategoryEnum? category)?  categorySelected,TResult? Function( NewsCategoryEnum? category,  String query,  bool withLoading)?  loadRequested,TResult? Function( String newsId)?  favoriteToggled,TResult? Function( Set<String> ids)?  favoriteIdsUpdated,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _Refreshed() when refreshed != null:
return refreshed();case _SearchQueryChanged() when searchQueryChanged != null:
return searchQueryChanged(_that.query);case _CategorySelected() when categorySelected != null:
return categorySelected(_that.category);case _LoadRequested() when loadRequested != null:
return loadRequested(_that.category,_that.query,_that.withLoading);case _FavoriteToggled() when favoriteToggled != null:
return favoriteToggled(_that.newsId);case _FavoriteIdsUpdated() when favoriteIdsUpdated != null:
return favoriteIdsUpdated(_that.ids);case _:
  return null;

}
}

}

/// @nodoc


class _Started implements OverviewEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OverviewEvent.started()';
}


}




/// @nodoc


class _Refreshed implements OverviewEvent {
  const _Refreshed();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Refreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OverviewEvent.refreshed()';
}


}




/// @nodoc


class _SearchQueryChanged implements OverviewEvent {
  const _SearchQueryChanged(this.query);
  

 final  String query;

/// Create a copy of OverviewEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchQueryChangedCopyWith<_SearchQueryChanged> get copyWith => __$SearchQueryChangedCopyWithImpl<_SearchQueryChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchQueryChanged&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString() {
  return 'OverviewEvent.searchQueryChanged(query: $query)';
}


}

/// @nodoc
abstract mixin class _$SearchQueryChangedCopyWith<$Res> implements $OverviewEventCopyWith<$Res> {
  factory _$SearchQueryChangedCopyWith(_SearchQueryChanged value, $Res Function(_SearchQueryChanged) _then) = __$SearchQueryChangedCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class __$SearchQueryChangedCopyWithImpl<$Res>
    implements _$SearchQueryChangedCopyWith<$Res> {
  __$SearchQueryChangedCopyWithImpl(this._self, this._then);

  final _SearchQueryChanged _self;
  final $Res Function(_SearchQueryChanged) _then;

/// Create a copy of OverviewEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(_SearchQueryChanged(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _CategorySelected implements OverviewEvent {
  const _CategorySelected(this.category);
  

 final  NewsCategoryEnum? category;

/// Create a copy of OverviewEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategorySelectedCopyWith<_CategorySelected> get copyWith => __$CategorySelectedCopyWithImpl<_CategorySelected>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategorySelected&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode => Object.hash(runtimeType,category);

@override
String toString() {
  return 'OverviewEvent.categorySelected(category: $category)';
}


}

/// @nodoc
abstract mixin class _$CategorySelectedCopyWith<$Res> implements $OverviewEventCopyWith<$Res> {
  factory _$CategorySelectedCopyWith(_CategorySelected value, $Res Function(_CategorySelected) _then) = __$CategorySelectedCopyWithImpl;
@useResult
$Res call({
 NewsCategoryEnum? category
});




}
/// @nodoc
class __$CategorySelectedCopyWithImpl<$Res>
    implements _$CategorySelectedCopyWith<$Res> {
  __$CategorySelectedCopyWithImpl(this._self, this._then);

  final _CategorySelected _self;
  final $Res Function(_CategorySelected) _then;

/// Create a copy of OverviewEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? category = freezed,}) {
  return _then(_CategorySelected(
freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as NewsCategoryEnum?,
  ));
}


}

/// @nodoc


class _LoadRequested implements OverviewEvent {
  const _LoadRequested({required this.category, this.query = '', this.withLoading = true});
  

 final  NewsCategoryEnum? category;
@JsonKey() final  String query;
@JsonKey() final  bool withLoading;

/// Create a copy of OverviewEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadRequestedCopyWith<_LoadRequested> get copyWith => __$LoadRequestedCopyWithImpl<_LoadRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadRequested&&(identical(other.category, category) || other.category == category)&&(identical(other.query, query) || other.query == query)&&(identical(other.withLoading, withLoading) || other.withLoading == withLoading));
}


@override
int get hashCode => Object.hash(runtimeType,category,query,withLoading);

@override
String toString() {
  return 'OverviewEvent.loadRequested(category: $category, query: $query, withLoading: $withLoading)';
}


}

/// @nodoc
abstract mixin class _$LoadRequestedCopyWith<$Res> implements $OverviewEventCopyWith<$Res> {
  factory _$LoadRequestedCopyWith(_LoadRequested value, $Res Function(_LoadRequested) _then) = __$LoadRequestedCopyWithImpl;
@useResult
$Res call({
 NewsCategoryEnum? category, String query, bool withLoading
});




}
/// @nodoc
class __$LoadRequestedCopyWithImpl<$Res>
    implements _$LoadRequestedCopyWith<$Res> {
  __$LoadRequestedCopyWithImpl(this._self, this._then);

  final _LoadRequested _self;
  final $Res Function(_LoadRequested) _then;

/// Create a copy of OverviewEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? category = freezed,Object? query = null,Object? withLoading = null,}) {
  return _then(_LoadRequested(
category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as NewsCategoryEnum?,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,withLoading: null == withLoading ? _self.withLoading : withLoading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _FavoriteToggled implements OverviewEvent {
  const _FavoriteToggled(this.newsId);
  

 final  String newsId;

/// Create a copy of OverviewEvent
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
  return 'OverviewEvent.favoriteToggled(newsId: $newsId)';
}


}

/// @nodoc
abstract mixin class _$FavoriteToggledCopyWith<$Res> implements $OverviewEventCopyWith<$Res> {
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

/// Create a copy of OverviewEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? newsId = null,}) {
  return _then(_FavoriteToggled(
null == newsId ? _self.newsId : newsId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _FavoriteIdsUpdated implements OverviewEvent {
  const _FavoriteIdsUpdated(final  Set<String> ids): _ids = ids;
  

 final  Set<String> _ids;
 Set<String> get ids {
  if (_ids is EqualUnmodifiableSetView) return _ids;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_ids);
}


/// Create a copy of OverviewEvent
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
  return 'OverviewEvent.favoriteIdsUpdated(ids: $ids)';
}


}

/// @nodoc
abstract mixin class _$FavoriteIdsUpdatedCopyWith<$Res> implements $OverviewEventCopyWith<$Res> {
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

/// Create a copy of OverviewEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? ids = null,}) {
  return _then(_FavoriteIdsUpdated(
null == ids ? _self._ids : ids // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}


}

/// @nodoc
mixin _$OverviewState {

 List<News> get news; Set<String> get favoriteIds; NewsCategoryEnum? get selectedCategory; String get searchQuery; bool get isLoading; bool get isOffline; String? get errorMessage;
/// Create a copy of OverviewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OverviewStateCopyWith<OverviewState> get copyWith => _$OverviewStateCopyWithImpl<OverviewState>(this as OverviewState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OverviewState&&const DeepCollectionEquality().equals(other.news, news)&&const DeepCollectionEquality().equals(other.favoriteIds, favoriteIds)&&(identical(other.selectedCategory, selectedCategory) || other.selectedCategory == selectedCategory)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isOffline, isOffline) || other.isOffline == isOffline)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(news),const DeepCollectionEquality().hash(favoriteIds),selectedCategory,searchQuery,isLoading,isOffline,errorMessage);

@override
String toString() {
  return 'OverviewState(news: $news, favoriteIds: $favoriteIds, selectedCategory: $selectedCategory, searchQuery: $searchQuery, isLoading: $isLoading, isOffline: $isOffline, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $OverviewStateCopyWith<$Res>  {
  factory $OverviewStateCopyWith(OverviewState value, $Res Function(OverviewState) _then) = _$OverviewStateCopyWithImpl;
@useResult
$Res call({
 List<News> news, Set<String> favoriteIds, NewsCategoryEnum? selectedCategory, String searchQuery, bool isLoading, bool isOffline, String? errorMessage
});




}
/// @nodoc
class _$OverviewStateCopyWithImpl<$Res>
    implements $OverviewStateCopyWith<$Res> {
  _$OverviewStateCopyWithImpl(this._self, this._then);

  final OverviewState _self;
  final $Res Function(OverviewState) _then;

/// Create a copy of OverviewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? news = null,Object? favoriteIds = null,Object? selectedCategory = freezed,Object? searchQuery = null,Object? isLoading = null,Object? isOffline = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
news: null == news ? _self.news : news // ignore: cast_nullable_to_non_nullable
as List<News>,favoriteIds: null == favoriteIds ? _self.favoriteIds : favoriteIds // ignore: cast_nullable_to_non_nullable
as Set<String>,selectedCategory: freezed == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as NewsCategoryEnum?,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isOffline: null == isOffline ? _self.isOffline : isOffline // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OverviewState].
extension OverviewStatePatterns on OverviewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OverviewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OverviewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OverviewState value)  $default,){
final _that = this;
switch (_that) {
case _OverviewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OverviewState value)?  $default,){
final _that = this;
switch (_that) {
case _OverviewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<News> news,  Set<String> favoriteIds,  NewsCategoryEnum? selectedCategory,  String searchQuery,  bool isLoading,  bool isOffline,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OverviewState() when $default != null:
return $default(_that.news,_that.favoriteIds,_that.selectedCategory,_that.searchQuery,_that.isLoading,_that.isOffline,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<News> news,  Set<String> favoriteIds,  NewsCategoryEnum? selectedCategory,  String searchQuery,  bool isLoading,  bool isOffline,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _OverviewState():
return $default(_that.news,_that.favoriteIds,_that.selectedCategory,_that.searchQuery,_that.isLoading,_that.isOffline,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<News> news,  Set<String> favoriteIds,  NewsCategoryEnum? selectedCategory,  String searchQuery,  bool isLoading,  bool isOffline,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _OverviewState() when $default != null:
return $default(_that.news,_that.favoriteIds,_that.selectedCategory,_that.searchQuery,_that.isLoading,_that.isOffline,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _OverviewState implements OverviewState {
  const _OverviewState({final  List<News> news = const <News>[], final  Set<String> favoriteIds = const <String>{}, this.selectedCategory, this.searchQuery = '', this.isLoading = false, this.isOffline = false, this.errorMessage}): _news = news,_favoriteIds = favoriteIds;
  

 final  List<News> _news;
@override@JsonKey() List<News> get news {
  if (_news is EqualUnmodifiableListView) return _news;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_news);
}

 final  Set<String> _favoriteIds;
@override@JsonKey() Set<String> get favoriteIds {
  if (_favoriteIds is EqualUnmodifiableSetView) return _favoriteIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_favoriteIds);
}

@override final  NewsCategoryEnum? selectedCategory;
@override@JsonKey() final  String searchQuery;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isOffline;
@override final  String? errorMessage;

/// Create a copy of OverviewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OverviewStateCopyWith<_OverviewState> get copyWith => __$OverviewStateCopyWithImpl<_OverviewState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OverviewState&&const DeepCollectionEquality().equals(other._news, _news)&&const DeepCollectionEquality().equals(other._favoriteIds, _favoriteIds)&&(identical(other.selectedCategory, selectedCategory) || other.selectedCategory == selectedCategory)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isOffline, isOffline) || other.isOffline == isOffline)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_news),const DeepCollectionEquality().hash(_favoriteIds),selectedCategory,searchQuery,isLoading,isOffline,errorMessage);

@override
String toString() {
  return 'OverviewState(news: $news, favoriteIds: $favoriteIds, selectedCategory: $selectedCategory, searchQuery: $searchQuery, isLoading: $isLoading, isOffline: $isOffline, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$OverviewStateCopyWith<$Res> implements $OverviewStateCopyWith<$Res> {
  factory _$OverviewStateCopyWith(_OverviewState value, $Res Function(_OverviewState) _then) = __$OverviewStateCopyWithImpl;
@override @useResult
$Res call({
 List<News> news, Set<String> favoriteIds, NewsCategoryEnum? selectedCategory, String searchQuery, bool isLoading, bool isOffline, String? errorMessage
});




}
/// @nodoc
class __$OverviewStateCopyWithImpl<$Res>
    implements _$OverviewStateCopyWith<$Res> {
  __$OverviewStateCopyWithImpl(this._self, this._then);

  final _OverviewState _self;
  final $Res Function(_OverviewState) _then;

/// Create a copy of OverviewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? news = null,Object? favoriteIds = null,Object? selectedCategory = freezed,Object? searchQuery = null,Object? isLoading = null,Object? isOffline = null,Object? errorMessage = freezed,}) {
  return _then(_OverviewState(
news: null == news ? _self._news : news // ignore: cast_nullable_to_non_nullable
as List<News>,favoriteIds: null == favoriteIds ? _self._favoriteIds : favoriteIds // ignore: cast_nullable_to_non_nullable
as Set<String>,selectedCategory: freezed == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as NewsCategoryEnum?,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isOffline: null == isOffline ? _self.isOffline : isOffline // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
