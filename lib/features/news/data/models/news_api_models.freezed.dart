// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'news_api_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NewsApiResponseModel {

 String? get status; int? get totalResults; List<NewsApiArticleModel>? get articles;
/// Create a copy of NewsApiResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewsApiResponseModelCopyWith<NewsApiResponseModel> get copyWith => _$NewsApiResponseModelCopyWithImpl<NewsApiResponseModel>(this as NewsApiResponseModel, _$identity);

  /// Serializes this NewsApiResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewsApiResponseModel&&(identical(other.status, status) || other.status == status)&&(identical(other.totalResults, totalResults) || other.totalResults == totalResults)&&const DeepCollectionEquality().equals(other.articles, articles));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,totalResults,const DeepCollectionEquality().hash(articles));

@override
String toString() {
  return 'NewsApiResponseModel(status: $status, totalResults: $totalResults, articles: $articles)';
}


}

/// @nodoc
abstract mixin class $NewsApiResponseModelCopyWith<$Res>  {
  factory $NewsApiResponseModelCopyWith(NewsApiResponseModel value, $Res Function(NewsApiResponseModel) _then) = _$NewsApiResponseModelCopyWithImpl;
@useResult
$Res call({
 String? status, int? totalResults, List<NewsApiArticleModel>? articles
});




}
/// @nodoc
class _$NewsApiResponseModelCopyWithImpl<$Res>
    implements $NewsApiResponseModelCopyWith<$Res> {
  _$NewsApiResponseModelCopyWithImpl(this._self, this._then);

  final NewsApiResponseModel _self;
  final $Res Function(NewsApiResponseModel) _then;

/// Create a copy of NewsApiResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = freezed,Object? totalResults = freezed,Object? articles = freezed,}) {
  return _then(_self.copyWith(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,totalResults: freezed == totalResults ? _self.totalResults : totalResults // ignore: cast_nullable_to_non_nullable
as int?,articles: freezed == articles ? _self.articles : articles // ignore: cast_nullable_to_non_nullable
as List<NewsApiArticleModel>?,
  ));
}

}


/// Adds pattern-matching-related methods to [NewsApiResponseModel].
extension NewsApiResponseModelPatterns on NewsApiResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NewsApiResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NewsApiResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NewsApiResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _NewsApiResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NewsApiResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _NewsApiResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? status,  int? totalResults,  List<NewsApiArticleModel>? articles)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NewsApiResponseModel() when $default != null:
return $default(_that.status,_that.totalResults,_that.articles);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? status,  int? totalResults,  List<NewsApiArticleModel>? articles)  $default,) {final _that = this;
switch (_that) {
case _NewsApiResponseModel():
return $default(_that.status,_that.totalResults,_that.articles);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? status,  int? totalResults,  List<NewsApiArticleModel>? articles)?  $default,) {final _that = this;
switch (_that) {
case _NewsApiResponseModel() when $default != null:
return $default(_that.status,_that.totalResults,_that.articles);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NewsApiResponseModel implements NewsApiResponseModel {
  const _NewsApiResponseModel({this.status, this.totalResults, final  List<NewsApiArticleModel>? articles}): _articles = articles;
  factory _NewsApiResponseModel.fromJson(Map<String, dynamic> json) => _$NewsApiResponseModelFromJson(json);

@override final  String? status;
@override final  int? totalResults;
 final  List<NewsApiArticleModel>? _articles;
@override List<NewsApiArticleModel>? get articles {
  final value = _articles;
  if (value == null) return null;
  if (_articles is EqualUnmodifiableListView) return _articles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of NewsApiResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewsApiResponseModelCopyWith<_NewsApiResponseModel> get copyWith => __$NewsApiResponseModelCopyWithImpl<_NewsApiResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NewsApiResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewsApiResponseModel&&(identical(other.status, status) || other.status == status)&&(identical(other.totalResults, totalResults) || other.totalResults == totalResults)&&const DeepCollectionEquality().equals(other._articles, _articles));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,totalResults,const DeepCollectionEquality().hash(_articles));

@override
String toString() {
  return 'NewsApiResponseModel(status: $status, totalResults: $totalResults, articles: $articles)';
}


}

/// @nodoc
abstract mixin class _$NewsApiResponseModelCopyWith<$Res> implements $NewsApiResponseModelCopyWith<$Res> {
  factory _$NewsApiResponseModelCopyWith(_NewsApiResponseModel value, $Res Function(_NewsApiResponseModel) _then) = __$NewsApiResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String? status, int? totalResults, List<NewsApiArticleModel>? articles
});




}
/// @nodoc
class __$NewsApiResponseModelCopyWithImpl<$Res>
    implements _$NewsApiResponseModelCopyWith<$Res> {
  __$NewsApiResponseModelCopyWithImpl(this._self, this._then);

  final _NewsApiResponseModel _self;
  final $Res Function(_NewsApiResponseModel) _then;

/// Create a copy of NewsApiResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = freezed,Object? totalResults = freezed,Object? articles = freezed,}) {
  return _then(_NewsApiResponseModel(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,totalResults: freezed == totalResults ? _self.totalResults : totalResults // ignore: cast_nullable_to_non_nullable
as int?,articles: freezed == articles ? _self._articles : articles // ignore: cast_nullable_to_non_nullable
as List<NewsApiArticleModel>?,
  ));
}


}


/// @nodoc
mixin _$NewsApiArticleModel {

 NewsApiSourceModel? get source; String? get author; String? get title; String? get description; String? get url; String? get urlToImage; String? get publishedAt; String? get content;
/// Create a copy of NewsApiArticleModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewsApiArticleModelCopyWith<NewsApiArticleModel> get copyWith => _$NewsApiArticleModelCopyWithImpl<NewsApiArticleModel>(this as NewsApiArticleModel, _$identity);

  /// Serializes this NewsApiArticleModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewsApiArticleModel&&(identical(other.source, source) || other.source == source)&&(identical(other.author, author) || other.author == author)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.url, url) || other.url == url)&&(identical(other.urlToImage, urlToImage) || other.urlToImage == urlToImage)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.content, content) || other.content == content));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,source,author,title,description,url,urlToImage,publishedAt,content);

@override
String toString() {
  return 'NewsApiArticleModel(source: $source, author: $author, title: $title, description: $description, url: $url, urlToImage: $urlToImage, publishedAt: $publishedAt, content: $content)';
}


}

/// @nodoc
abstract mixin class $NewsApiArticleModelCopyWith<$Res>  {
  factory $NewsApiArticleModelCopyWith(NewsApiArticleModel value, $Res Function(NewsApiArticleModel) _then) = _$NewsApiArticleModelCopyWithImpl;
@useResult
$Res call({
 NewsApiSourceModel? source, String? author, String? title, String? description, String? url, String? urlToImage, String? publishedAt, String? content
});


$NewsApiSourceModelCopyWith<$Res>? get source;

}
/// @nodoc
class _$NewsApiArticleModelCopyWithImpl<$Res>
    implements $NewsApiArticleModelCopyWith<$Res> {
  _$NewsApiArticleModelCopyWithImpl(this._self, this._then);

  final NewsApiArticleModel _self;
  final $Res Function(NewsApiArticleModel) _then;

/// Create a copy of NewsApiArticleModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = freezed,Object? author = freezed,Object? title = freezed,Object? description = freezed,Object? url = freezed,Object? urlToImage = freezed,Object? publishedAt = freezed,Object? content = freezed,}) {
  return _then(_self.copyWith(
source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as NewsApiSourceModel?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,urlToImage: freezed == urlToImage ? _self.urlToImage : urlToImage // ignore: cast_nullable_to_non_nullable
as String?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as String?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of NewsApiArticleModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NewsApiSourceModelCopyWith<$Res>? get source {
    if (_self.source == null) {
    return null;
  }

  return $NewsApiSourceModelCopyWith<$Res>(_self.source!, (value) {
    return _then(_self.copyWith(source: value));
  });
}
}


/// Adds pattern-matching-related methods to [NewsApiArticleModel].
extension NewsApiArticleModelPatterns on NewsApiArticleModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NewsApiArticleModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NewsApiArticleModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NewsApiArticleModel value)  $default,){
final _that = this;
switch (_that) {
case _NewsApiArticleModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NewsApiArticleModel value)?  $default,){
final _that = this;
switch (_that) {
case _NewsApiArticleModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NewsApiSourceModel? source,  String? author,  String? title,  String? description,  String? url,  String? urlToImage,  String? publishedAt,  String? content)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NewsApiArticleModel() when $default != null:
return $default(_that.source,_that.author,_that.title,_that.description,_that.url,_that.urlToImage,_that.publishedAt,_that.content);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NewsApiSourceModel? source,  String? author,  String? title,  String? description,  String? url,  String? urlToImage,  String? publishedAt,  String? content)  $default,) {final _that = this;
switch (_that) {
case _NewsApiArticleModel():
return $default(_that.source,_that.author,_that.title,_that.description,_that.url,_that.urlToImage,_that.publishedAt,_that.content);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NewsApiSourceModel? source,  String? author,  String? title,  String? description,  String? url,  String? urlToImage,  String? publishedAt,  String? content)?  $default,) {final _that = this;
switch (_that) {
case _NewsApiArticleModel() when $default != null:
return $default(_that.source,_that.author,_that.title,_that.description,_that.url,_that.urlToImage,_that.publishedAt,_that.content);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NewsApiArticleModel implements NewsApiArticleModel {
  const _NewsApiArticleModel({this.source, this.author, this.title, this.description, this.url, this.urlToImage, this.publishedAt, this.content});
  factory _NewsApiArticleModel.fromJson(Map<String, dynamic> json) => _$NewsApiArticleModelFromJson(json);

@override final  NewsApiSourceModel? source;
@override final  String? author;
@override final  String? title;
@override final  String? description;
@override final  String? url;
@override final  String? urlToImage;
@override final  String? publishedAt;
@override final  String? content;

/// Create a copy of NewsApiArticleModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewsApiArticleModelCopyWith<_NewsApiArticleModel> get copyWith => __$NewsApiArticleModelCopyWithImpl<_NewsApiArticleModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NewsApiArticleModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewsApiArticleModel&&(identical(other.source, source) || other.source == source)&&(identical(other.author, author) || other.author == author)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.url, url) || other.url == url)&&(identical(other.urlToImage, urlToImage) || other.urlToImage == urlToImage)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.content, content) || other.content == content));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,source,author,title,description,url,urlToImage,publishedAt,content);

@override
String toString() {
  return 'NewsApiArticleModel(source: $source, author: $author, title: $title, description: $description, url: $url, urlToImage: $urlToImage, publishedAt: $publishedAt, content: $content)';
}


}

/// @nodoc
abstract mixin class _$NewsApiArticleModelCopyWith<$Res> implements $NewsApiArticleModelCopyWith<$Res> {
  factory _$NewsApiArticleModelCopyWith(_NewsApiArticleModel value, $Res Function(_NewsApiArticleModel) _then) = __$NewsApiArticleModelCopyWithImpl;
@override @useResult
$Res call({
 NewsApiSourceModel? source, String? author, String? title, String? description, String? url, String? urlToImage, String? publishedAt, String? content
});


@override $NewsApiSourceModelCopyWith<$Res>? get source;

}
/// @nodoc
class __$NewsApiArticleModelCopyWithImpl<$Res>
    implements _$NewsApiArticleModelCopyWith<$Res> {
  __$NewsApiArticleModelCopyWithImpl(this._self, this._then);

  final _NewsApiArticleModel _self;
  final $Res Function(_NewsApiArticleModel) _then;

/// Create a copy of NewsApiArticleModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? source = freezed,Object? author = freezed,Object? title = freezed,Object? description = freezed,Object? url = freezed,Object? urlToImage = freezed,Object? publishedAt = freezed,Object? content = freezed,}) {
  return _then(_NewsApiArticleModel(
source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as NewsApiSourceModel?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,urlToImage: freezed == urlToImage ? _self.urlToImage : urlToImage // ignore: cast_nullable_to_non_nullable
as String?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as String?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of NewsApiArticleModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NewsApiSourceModelCopyWith<$Res>? get source {
    if (_self.source == null) {
    return null;
  }

  return $NewsApiSourceModelCopyWith<$Res>(_self.source!, (value) {
    return _then(_self.copyWith(source: value));
  });
}
}


/// @nodoc
mixin _$NewsApiSourceModel {

 String? get id; String? get name;
/// Create a copy of NewsApiSourceModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewsApiSourceModelCopyWith<NewsApiSourceModel> get copyWith => _$NewsApiSourceModelCopyWithImpl<NewsApiSourceModel>(this as NewsApiSourceModel, _$identity);

  /// Serializes this NewsApiSourceModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewsApiSourceModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'NewsApiSourceModel(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class $NewsApiSourceModelCopyWith<$Res>  {
  factory $NewsApiSourceModelCopyWith(NewsApiSourceModel value, $Res Function(NewsApiSourceModel) _then) = _$NewsApiSourceModelCopyWithImpl;
@useResult
$Res call({
 String? id, String? name
});




}
/// @nodoc
class _$NewsApiSourceModelCopyWithImpl<$Res>
    implements $NewsApiSourceModelCopyWith<$Res> {
  _$NewsApiSourceModelCopyWithImpl(this._self, this._then);

  final NewsApiSourceModel _self;
  final $Res Function(NewsApiSourceModel) _then;

/// Create a copy of NewsApiSourceModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NewsApiSourceModel].
extension NewsApiSourceModelPatterns on NewsApiSourceModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NewsApiSourceModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NewsApiSourceModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NewsApiSourceModel value)  $default,){
final _that = this;
switch (_that) {
case _NewsApiSourceModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NewsApiSourceModel value)?  $default,){
final _that = this;
switch (_that) {
case _NewsApiSourceModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NewsApiSourceModel() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? name)  $default,) {final _that = this;
switch (_that) {
case _NewsApiSourceModel():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? name)?  $default,) {final _that = this;
switch (_that) {
case _NewsApiSourceModel() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NewsApiSourceModel implements NewsApiSourceModel {
  const _NewsApiSourceModel({this.id, this.name});
  factory _NewsApiSourceModel.fromJson(Map<String, dynamic> json) => _$NewsApiSourceModelFromJson(json);

@override final  String? id;
@override final  String? name;

/// Create a copy of NewsApiSourceModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewsApiSourceModelCopyWith<_NewsApiSourceModel> get copyWith => __$NewsApiSourceModelCopyWithImpl<_NewsApiSourceModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NewsApiSourceModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewsApiSourceModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'NewsApiSourceModel(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$NewsApiSourceModelCopyWith<$Res> implements $NewsApiSourceModelCopyWith<$Res> {
  factory _$NewsApiSourceModelCopyWith(_NewsApiSourceModel value, $Res Function(_NewsApiSourceModel) _then) = __$NewsApiSourceModelCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? name
});




}
/// @nodoc
class __$NewsApiSourceModelCopyWithImpl<$Res>
    implements _$NewsApiSourceModelCopyWith<$Res> {
  __$NewsApiSourceModelCopyWithImpl(this._self, this._then);

  final _NewsApiSourceModel _self;
  final $Res Function(_NewsApiSourceModel) _then;

/// Create a copy of NewsApiSourceModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(_NewsApiSourceModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
