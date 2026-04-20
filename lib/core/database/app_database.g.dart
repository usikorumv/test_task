// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $NewsTableTable extends NewsTable
    with TableInfo<$NewsTableTable, NewsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NewsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scopeKeyMeta = const VerificationMeta(
    'scopeKey',
  );
  @override
  late final GeneratedColumn<String> scopeKey = GeneratedColumn<String>(
    'scope_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('home'),
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subtitleMeta = const VerificationMeta(
    'subtitle',
  );
  @override
  late final GeneratedColumn<String> subtitle = GeneratedColumn<String>(
    'subtitle',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _publishedAtMeta = const VerificationMeta(
    'publishedAt',
  );
  @override
  late final GeneratedColumn<DateTime> publishedAt = GeneratedColumn<DateTime>(
    'published_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
    'url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isFavoriteMeta = const VerificationMeta(
    'isFavorite',
  );
  @override
  late final GeneratedColumn<bool> isFavorite = GeneratedColumn<bool>(
    'is_favorite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_favorite" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isFavoriteOnlyMeta = const VerificationMeta(
    'isFavoriteOnly',
  );
  @override
  late final GeneratedColumn<bool> isFavoriteOnly = GeneratedColumn<bool>(
    'is_favorite_only',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_favorite_only" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    scopeKey,
    category,
    title,
    subtitle,
    imageUrl,
    source,
    publishedAt,
    content,
    url,
    isFavorite,
    isFavoriteOnly,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'news_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<NewsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('scope_key')) {
      context.handle(
        _scopeKeyMeta,
        scopeKey.isAcceptableOrUnknown(data['scope_key']!, _scopeKeyMeta),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('subtitle')) {
      context.handle(
        _subtitleMeta,
        subtitle.isAcceptableOrUnknown(data['subtitle']!, _subtitleMeta),
      );
    } else if (isInserting) {
      context.missing(_subtitleMeta);
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_imageUrlMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('published_at')) {
      context.handle(
        _publishedAtMeta,
        publishedAt.isAcceptableOrUnknown(
          data['published_at']!,
          _publishedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_publishedAtMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('url')) {
      context.handle(
        _urlMeta,
        url.isAcceptableOrUnknown(data['url']!, _urlMeta),
      );
    } else if (isInserting) {
      context.missing(_urlMeta);
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
        _isFavoriteMeta,
        isFavorite.isAcceptableOrUnknown(data['is_favorite']!, _isFavoriteMeta),
      );
    }
    if (data.containsKey('is_favorite_only')) {
      context.handle(
        _isFavoriteOnlyMeta,
        isFavoriteOnly.isAcceptableOrUnknown(
          data['is_favorite_only']!,
          _isFavoriteOnlyMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NewsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NewsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      scopeKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scope_key'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      subtitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subtitle'],
      )!,
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      publishedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}published_at'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      url: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}url'],
      )!,
      isFavorite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_favorite'],
      )!,
      isFavoriteOnly: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_favorite_only'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $NewsTableTable createAlias(String alias) {
    return $NewsTableTable(attachedDatabase, alias);
  }
}

class NewsTableData extends DataClass implements Insertable<NewsTableData> {
  final String id;
  final String scopeKey;
  final String category;
  final String title;
  final String subtitle;
  final String imageUrl;
  final String source;
  final DateTime publishedAt;
  final String content;
  final String url;
  final bool isFavorite;
  final bool isFavoriteOnly;
  final DateTime updatedAt;
  const NewsTableData({
    required this.id,
    required this.scopeKey,
    required this.category,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.source,
    required this.publishedAt,
    required this.content,
    required this.url,
    required this.isFavorite,
    required this.isFavoriteOnly,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['scope_key'] = Variable<String>(scopeKey);
    map['category'] = Variable<String>(category);
    map['title'] = Variable<String>(title);
    map['subtitle'] = Variable<String>(subtitle);
    map['image_url'] = Variable<String>(imageUrl);
    map['source'] = Variable<String>(source);
    map['published_at'] = Variable<DateTime>(publishedAt);
    map['content'] = Variable<String>(content);
    map['url'] = Variable<String>(url);
    map['is_favorite'] = Variable<bool>(isFavorite);
    map['is_favorite_only'] = Variable<bool>(isFavoriteOnly);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  NewsTableCompanion toCompanion(bool nullToAbsent) {
    return NewsTableCompanion(
      id: Value(id),
      scopeKey: Value(scopeKey),
      category: Value(category),
      title: Value(title),
      subtitle: Value(subtitle),
      imageUrl: Value(imageUrl),
      source: Value(source),
      publishedAt: Value(publishedAt),
      content: Value(content),
      url: Value(url),
      isFavorite: Value(isFavorite),
      isFavoriteOnly: Value(isFavoriteOnly),
      updatedAt: Value(updatedAt),
    );
  }

  factory NewsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NewsTableData(
      id: serializer.fromJson<String>(json['id']),
      scopeKey: serializer.fromJson<String>(json['scopeKey']),
      category: serializer.fromJson<String>(json['category']),
      title: serializer.fromJson<String>(json['title']),
      subtitle: serializer.fromJson<String>(json['subtitle']),
      imageUrl: serializer.fromJson<String>(json['imageUrl']),
      source: serializer.fromJson<String>(json['source']),
      publishedAt: serializer.fromJson<DateTime>(json['publishedAt']),
      content: serializer.fromJson<String>(json['content']),
      url: serializer.fromJson<String>(json['url']),
      isFavorite: serializer.fromJson<bool>(json['isFavorite']),
      isFavoriteOnly: serializer.fromJson<bool>(json['isFavoriteOnly']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'scopeKey': serializer.toJson<String>(scopeKey),
      'category': serializer.toJson<String>(category),
      'title': serializer.toJson<String>(title),
      'subtitle': serializer.toJson<String>(subtitle),
      'imageUrl': serializer.toJson<String>(imageUrl),
      'source': serializer.toJson<String>(source),
      'publishedAt': serializer.toJson<DateTime>(publishedAt),
      'content': serializer.toJson<String>(content),
      'url': serializer.toJson<String>(url),
      'isFavorite': serializer.toJson<bool>(isFavorite),
      'isFavoriteOnly': serializer.toJson<bool>(isFavoriteOnly),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  NewsTableData copyWith({
    String? id,
    String? scopeKey,
    String? category,
    String? title,
    String? subtitle,
    String? imageUrl,
    String? source,
    DateTime? publishedAt,
    String? content,
    String? url,
    bool? isFavorite,
    bool? isFavoriteOnly,
    DateTime? updatedAt,
  }) => NewsTableData(
    id: id ?? this.id,
    scopeKey: scopeKey ?? this.scopeKey,
    category: category ?? this.category,
    title: title ?? this.title,
    subtitle: subtitle ?? this.subtitle,
    imageUrl: imageUrl ?? this.imageUrl,
    source: source ?? this.source,
    publishedAt: publishedAt ?? this.publishedAt,
    content: content ?? this.content,
    url: url ?? this.url,
    isFavorite: isFavorite ?? this.isFavorite,
    isFavoriteOnly: isFavoriteOnly ?? this.isFavoriteOnly,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  NewsTableData copyWithCompanion(NewsTableCompanion data) {
    return NewsTableData(
      id: data.id.present ? data.id.value : this.id,
      scopeKey: data.scopeKey.present ? data.scopeKey.value : this.scopeKey,
      category: data.category.present ? data.category.value : this.category,
      title: data.title.present ? data.title.value : this.title,
      subtitle: data.subtitle.present ? data.subtitle.value : this.subtitle,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      source: data.source.present ? data.source.value : this.source,
      publishedAt: data.publishedAt.present
          ? data.publishedAt.value
          : this.publishedAt,
      content: data.content.present ? data.content.value : this.content,
      url: data.url.present ? data.url.value : this.url,
      isFavorite: data.isFavorite.present
          ? data.isFavorite.value
          : this.isFavorite,
      isFavoriteOnly: data.isFavoriteOnly.present
          ? data.isFavoriteOnly.value
          : this.isFavoriteOnly,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NewsTableData(')
          ..write('id: $id, ')
          ..write('scopeKey: $scopeKey, ')
          ..write('category: $category, ')
          ..write('title: $title, ')
          ..write('subtitle: $subtitle, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('source: $source, ')
          ..write('publishedAt: $publishedAt, ')
          ..write('content: $content, ')
          ..write('url: $url, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('isFavoriteOnly: $isFavoriteOnly, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    scopeKey,
    category,
    title,
    subtitle,
    imageUrl,
    source,
    publishedAt,
    content,
    url,
    isFavorite,
    isFavoriteOnly,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NewsTableData &&
          other.id == this.id &&
          other.scopeKey == this.scopeKey &&
          other.category == this.category &&
          other.title == this.title &&
          other.subtitle == this.subtitle &&
          other.imageUrl == this.imageUrl &&
          other.source == this.source &&
          other.publishedAt == this.publishedAt &&
          other.content == this.content &&
          other.url == this.url &&
          other.isFavorite == this.isFavorite &&
          other.isFavoriteOnly == this.isFavoriteOnly &&
          other.updatedAt == this.updatedAt);
}

class NewsTableCompanion extends UpdateCompanion<NewsTableData> {
  final Value<String> id;
  final Value<String> scopeKey;
  final Value<String> category;
  final Value<String> title;
  final Value<String> subtitle;
  final Value<String> imageUrl;
  final Value<String> source;
  final Value<DateTime> publishedAt;
  final Value<String> content;
  final Value<String> url;
  final Value<bool> isFavorite;
  final Value<bool> isFavoriteOnly;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const NewsTableCompanion({
    this.id = const Value.absent(),
    this.scopeKey = const Value.absent(),
    this.category = const Value.absent(),
    this.title = const Value.absent(),
    this.subtitle = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.source = const Value.absent(),
    this.publishedAt = const Value.absent(),
    this.content = const Value.absent(),
    this.url = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.isFavoriteOnly = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NewsTableCompanion.insert({
    required String id,
    this.scopeKey = const Value.absent(),
    required String category,
    required String title,
    required String subtitle,
    required String imageUrl,
    required String source,
    required DateTime publishedAt,
    required String content,
    required String url,
    this.isFavorite = const Value.absent(),
    this.isFavoriteOnly = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       category = Value(category),
       title = Value(title),
       subtitle = Value(subtitle),
       imageUrl = Value(imageUrl),
       source = Value(source),
       publishedAt = Value(publishedAt),
       content = Value(content),
       url = Value(url),
       updatedAt = Value(updatedAt);
  static Insertable<NewsTableData> custom({
    Expression<String>? id,
    Expression<String>? scopeKey,
    Expression<String>? category,
    Expression<String>? title,
    Expression<String>? subtitle,
    Expression<String>? imageUrl,
    Expression<String>? source,
    Expression<DateTime>? publishedAt,
    Expression<String>? content,
    Expression<String>? url,
    Expression<bool>? isFavorite,
    Expression<bool>? isFavoriteOnly,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (scopeKey != null) 'scope_key': scopeKey,
      if (category != null) 'category': category,
      if (title != null) 'title': title,
      if (subtitle != null) 'subtitle': subtitle,
      if (imageUrl != null) 'image_url': imageUrl,
      if (source != null) 'source': source,
      if (publishedAt != null) 'published_at': publishedAt,
      if (content != null) 'content': content,
      if (url != null) 'url': url,
      if (isFavorite != null) 'is_favorite': isFavorite,
      if (isFavoriteOnly != null) 'is_favorite_only': isFavoriteOnly,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NewsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? scopeKey,
    Value<String>? category,
    Value<String>? title,
    Value<String>? subtitle,
    Value<String>? imageUrl,
    Value<String>? source,
    Value<DateTime>? publishedAt,
    Value<String>? content,
    Value<String>? url,
    Value<bool>? isFavorite,
    Value<bool>? isFavoriteOnly,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return NewsTableCompanion(
      id: id ?? this.id,
      scopeKey: scopeKey ?? this.scopeKey,
      category: category ?? this.category,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      imageUrl: imageUrl ?? this.imageUrl,
      source: source ?? this.source,
      publishedAt: publishedAt ?? this.publishedAt,
      content: content ?? this.content,
      url: url ?? this.url,
      isFavorite: isFavorite ?? this.isFavorite,
      isFavoriteOnly: isFavoriteOnly ?? this.isFavoriteOnly,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (scopeKey.present) {
      map['scope_key'] = Variable<String>(scopeKey.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (subtitle.present) {
      map['subtitle'] = Variable<String>(subtitle.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (publishedAt.present) {
      map['published_at'] = Variable<DateTime>(publishedAt.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
    }
    if (isFavoriteOnly.present) {
      map['is_favorite_only'] = Variable<bool>(isFavoriteOnly.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NewsTableCompanion(')
          ..write('id: $id, ')
          ..write('scopeKey: $scopeKey, ')
          ..write('category: $category, ')
          ..write('title: $title, ')
          ..write('subtitle: $subtitle, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('source: $source, ')
          ..write('publishedAt: $publishedAt, ')
          ..write('content: $content, ')
          ..write('url: $url, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('isFavoriteOnly: $isFavoriteOnly, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $NewsTableTable newsTable = $NewsTableTable(this);
  late final NewsDao newsDao = NewsDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [newsTable];
}

typedef $$NewsTableTableCreateCompanionBuilder =
    NewsTableCompanion Function({
      required String id,
      Value<String> scopeKey,
      required String category,
      required String title,
      required String subtitle,
      required String imageUrl,
      required String source,
      required DateTime publishedAt,
      required String content,
      required String url,
      Value<bool> isFavorite,
      Value<bool> isFavoriteOnly,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$NewsTableTableUpdateCompanionBuilder =
    NewsTableCompanion Function({
      Value<String> id,
      Value<String> scopeKey,
      Value<String> category,
      Value<String> title,
      Value<String> subtitle,
      Value<String> imageUrl,
      Value<String> source,
      Value<DateTime> publishedAt,
      Value<String> content,
      Value<String> url,
      Value<bool> isFavorite,
      Value<bool> isFavoriteOnly,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$NewsTableTableFilterComposer
    extends Composer<_$AppDatabase, $NewsTableTable> {
  $$NewsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scopeKey => $composableBuilder(
    column: $table.scopeKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subtitle => $composableBuilder(
    column: $table.subtitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get publishedAt => $composableBuilder(
    column: $table.publishedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFavoriteOnly => $composableBuilder(
    column: $table.isFavoriteOnly,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NewsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $NewsTableTable> {
  $$NewsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scopeKey => $composableBuilder(
    column: $table.scopeKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subtitle => $composableBuilder(
    column: $table.subtitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get publishedAt => $composableBuilder(
    column: $table.publishedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFavoriteOnly => $composableBuilder(
    column: $table.isFavoriteOnly,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NewsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $NewsTableTable> {
  $$NewsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get scopeKey =>
      $composableBuilder(column: $table.scopeKey, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get subtitle =>
      $composableBuilder(column: $table.subtitle, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<DateTime> get publishedAt => $composableBuilder(
    column: $table.publishedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isFavoriteOnly => $composableBuilder(
    column: $table.isFavoriteOnly,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$NewsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NewsTableTable,
          NewsTableData,
          $$NewsTableTableFilterComposer,
          $$NewsTableTableOrderingComposer,
          $$NewsTableTableAnnotationComposer,
          $$NewsTableTableCreateCompanionBuilder,
          $$NewsTableTableUpdateCompanionBuilder,
          (
            NewsTableData,
            BaseReferences<_$AppDatabase, $NewsTableTable, NewsTableData>,
          ),
          NewsTableData,
          PrefetchHooks Function()
        > {
  $$NewsTableTableTableManager(_$AppDatabase db, $NewsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NewsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NewsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NewsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> scopeKey = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> subtitle = const Value.absent(),
                Value<String> imageUrl = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<DateTime> publishedAt = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<String> url = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<bool> isFavoriteOnly = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NewsTableCompanion(
                id: id,
                scopeKey: scopeKey,
                category: category,
                title: title,
                subtitle: subtitle,
                imageUrl: imageUrl,
                source: source,
                publishedAt: publishedAt,
                content: content,
                url: url,
                isFavorite: isFavorite,
                isFavoriteOnly: isFavoriteOnly,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> scopeKey = const Value.absent(),
                required String category,
                required String title,
                required String subtitle,
                required String imageUrl,
                required String source,
                required DateTime publishedAt,
                required String content,
                required String url,
                Value<bool> isFavorite = const Value.absent(),
                Value<bool> isFavoriteOnly = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => NewsTableCompanion.insert(
                id: id,
                scopeKey: scopeKey,
                category: category,
                title: title,
                subtitle: subtitle,
                imageUrl: imageUrl,
                source: source,
                publishedAt: publishedAt,
                content: content,
                url: url,
                isFavorite: isFavorite,
                isFavoriteOnly: isFavoriteOnly,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NewsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NewsTableTable,
      NewsTableData,
      $$NewsTableTableFilterComposer,
      $$NewsTableTableOrderingComposer,
      $$NewsTableTableAnnotationComposer,
      $$NewsTableTableCreateCompanionBuilder,
      $$NewsTableTableUpdateCompanionBuilder,
      (
        NewsTableData,
        BaseReferences<_$AppDatabase, $NewsTableTable, NewsTableData>,
      ),
      NewsTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$NewsTableTableTableManager get newsTable =>
      $$NewsTableTableTableManager(_db, _db.newsTable);
}

mixin _$NewsDaoMixin on DatabaseAccessor<AppDatabase> {
  $NewsTableTable get newsTable => attachedDatabase.newsTable;
  NewsDaoManager get managers => NewsDaoManager(this);
}

class NewsDaoManager {
  final _$NewsDaoMixin _db;
  NewsDaoManager(this._db);
  $$NewsTableTableTableManager get newsTable =>
      $$NewsTableTableTableManager(_db.attachedDatabase, _db.newsTable);
}
