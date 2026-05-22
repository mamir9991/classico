
class Summary {
  final String? type;
  final String? title;
  final String? displayTitle;
  final Namespace? namespace;
  final String? wikibaseItem;
  final Titles? titles;
  final int? pageId;
  final ImageInfo? thumbnail;
  final ImageInfo? originalImage;
  final String? lang;
  final String? dir;
  final String? revision;
  final String? tid;
  final DateTime? timestamp;
  final String? description;
  final String? descriptionSource;
  final ContentUrls? contentUrls;
  final String? extract;
  final String? extractHtml;

  Summary({
    this.type,
    this.title,
    this.displayTitle,
    this.namespace,
    this.wikibaseItem,
    this.titles,
    this.pageId,
    this.thumbnail,
    this.originalImage,
    this.lang,
    this.dir,
    this.revision,
    this.tid,
    this.timestamp,
    this.description,
    this.descriptionSource,
    this.contentUrls,
    this.extract,
    this.extractHtml,
  });

  factory Summary.fromJson(Map<String, dynamic> json) {
    return Summary(
      type: json['type'],
      title: json['title'],
      displayTitle: json['displaytitle'],
      namespace: json['namespace'] != null
          ? Namespace.fromJson(json['namespace'])
          : null,
      wikibaseItem: json['wikibase_item'],
      titles:
      json['titles'] != null ? Titles.fromJson(json['titles']) : null,
      pageId: json['pageid'],
      thumbnail: json['thumbnail'] != null
          ? ImageInfo.fromJson(json['thumbnail'])
          : null,
      originalImage: json['originalimage'] != null
          ? ImageInfo.fromJson(json['originalimage'])
          : null,
      lang: json['lang'],
      dir: json['dir'],
      revision: json['revision'],
      tid: json['tid'],
      timestamp: json['timestamp'] != null
          ? DateTime.parse(json['timestamp'])
          : null,
      description: json['description'],
      descriptionSource: json['description_source'],
      contentUrls: json['content_urls'] != null
          ? ContentUrls.fromJson(json['content_urls'])
          : null,
      extract: json['extract'],
      extractHtml: json['extract_html'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'title': title,
      'displaytitle': displayTitle,
      'namespace': namespace?.toJson(),
      'wikibase_item': wikibaseItem,
      'titles': titles?.toJson(),
      'pageid': pageId,
      'thumbnail': thumbnail?.toJson(),
      'originalimage': originalImage?.toJson(),
      'lang': lang,
      'dir': dir,
      'revision': revision,
      'tid': tid,
      'timestamp': timestamp?.toIso8601String(),
      'description': description,
      'description_source': descriptionSource,
      'content_urls': contentUrls?.toJson(),
      'extract': extract,
      'extract_html': extractHtml,
    };
  }
}

class Namespace {
  final int? id;
  final String? text;

  Namespace({
    this.id,
    this.text,
  });

  factory Namespace.fromJson(Map<String, dynamic> json) {
    return Namespace(
      id: json['id'],
      text: json['text'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
    };
  }
}

class Titles {
  final String? canonical;
  final String? normalized;
  final String? display;

  Titles({
    this.canonical,
    this.normalized,
    this.display,
  });

  factory Titles.fromJson(Map<String, dynamic> json) {
    return Titles(
      canonical: json['canonical'],
      normalized: json['normalized'],
      display: json['display'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'canonical': canonical,
      'normalized': normalized,
      'display': display,
    };
  }
}

class ImageInfo {
  final String? source;
  final int? width;
  final int? height;

  ImageInfo({
    this.source,
    this.width,
    this.height,
  });

  factory ImageInfo.fromJson(Map<String, dynamic> json) {
    return ImageInfo(
      source: json['source'],
      width: json['width'],
      height: json['height'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'source': source,
      'width': width,
      'height': height,
    };
  }
}

class ContentUrls {
  final UrlInfo? desktop;
  final UrlInfo? mobile;

  ContentUrls({
    this.desktop,
    this.mobile,
  });

  factory ContentUrls.fromJson(Map<String, dynamic> json) {
    return ContentUrls(
      desktop:
      json['desktop'] != null ? UrlInfo.fromJson(json['desktop']) : null,
      mobile:
      json['mobile'] != null ? UrlInfo.fromJson(json['mobile']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'desktop': desktop?.toJson(),
      'mobile': mobile?.toJson(),
    };
  }
}

class UrlInfo {
  final String? page;
  final String? revisions;
  final String? edit;
  final String? talk;

  UrlInfo({
    this.page,
    this.revisions,
    this.edit,
    this.talk,
  });

  factory UrlInfo.fromJson(Map<String, dynamic> json) {
    return UrlInfo(
      page: json['page'],
      revisions: json['revisions'],
      edit: json['edit'],
      talk: json['talk'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'page': page,
      'revisions': revisions,
      'edit': edit,
      'talk': talk,
    };
  }
}