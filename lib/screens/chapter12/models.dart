class Post {
  final int id;
  final String title;
  final String body;
  final int userId;

  Post({
    required this.id,
    required this.title,
    required this.body,
    required this.userId,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'userId': userId,
    };
  }
}

class User {
  final int id;
  final String name;
  final String email;
  final String username;
  final String website;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.username,
    required this.website,
  });
}

class Volume {
  final String id;
  final VolumeInfo volumeInfo;

  Volume({required this.id, required this.volumeInfo});

  factory Volume.fromJson(Map<String, dynamic> json) {
    return Volume(
      id: json['id'] ?? '',
      volumeInfo: VolumeInfo.fromJson(json['volumeInfo'] ?? {}),
    );
  }
}

class VolumeInfo {
  final String? title;
  final List<String>? authors;
  final String? publisher;
  final String? publishedDate;
  final String? description;
  final ImageLinks? imageLinks;
  final double? averageRating;
  final int? ratingsCount;
  final List<String>? categories;
  final String? language;
  final int? pageCount;
  final String? isbn10;
  final String? isbn13;

  VolumeInfo({
    this.title,
    this.authors,
    this.publisher,
    this.publishedDate,
    this.description,
    this.imageLinks,
    this.averageRating,
    this.ratingsCount,
    this.categories,
    this.language,
    this.pageCount,
    this.isbn10,
    this.isbn13,
  });

  factory VolumeInfo.fromJson(Map<String, dynamic> json) {
    String? isbn10;
    String? isbn13;

    if (json['industryIdentifiers'] != null) {
      final identifiers = json['industryIdentifiers'] as List;
      for (var id in identifiers) {
        final identifier = id['identifier'] as String;
        if (identifier.length == 10) {
          isbn10 = identifier;
        } else if (identifier.length == 13) {
          isbn13 = identifier;
        }
      }
    }

    return VolumeInfo(
      title: json['title'],
      authors: (json['authors'] as List<dynamic>?)?.cast<String>(),
      publisher: json['publisher'],
      publishedDate: json['publishedDate'],
      description: json['description'],
      imageLinks: json['imageLinks'] != null
          ? ImageLinks.fromJson(json['imageLinks'])
          : null,
      averageRating: json['averageRating']?.toDouble(),
      ratingsCount: json['ratingsCount'],
      categories: (json['categories'] as List<dynamic>?)?.cast<String>(),
      language: json['language'],
      pageCount: json['pageCount'],
      isbn10: isbn10,
      isbn13: isbn13,
    );
  }
}

class ImageLinks {
  final String? smallThumbnail;
  final String? thumbnail;

  ImageLinks({this.smallThumbnail, this.thumbnail});

  factory ImageLinks.fromJson(Map<String, dynamic> json) {
    return ImageLinks(
      smallThumbnail: json['smallThumbnail'],
      thumbnail: json['thumbnail'],
    );
  }
}
