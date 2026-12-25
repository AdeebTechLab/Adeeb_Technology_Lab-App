/// Video Data Model
/// Represents a video course in the app
class VideoModel {
  final String id;
  final String title;
  final String thumbnailUrl;
  final String videoUrl;
  final String category;
  final String description;
  final int duration;
  final int viewCount;
  final int likeCount;
  final bool isBookmarked;
  final bool isDownloaded;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const VideoModel({
    required this.id,
    required this.title,
    required this.thumbnailUrl,
    required this.videoUrl,
    required this.category,
    this.description = '',
    this.duration = 0,
    this.viewCount = 0,
    this.likeCount = 0,
    this.isBookmarked = false,
    this.isDownloaded = false,
    this.createdAt,
    this.updatedAt,
  });

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      id: json['id'] as String,
      title: json['title'] as String,
      thumbnailUrl: json['thumbnailUrl'] as String,
      videoUrl: json['videoUrl'] as String,
      category: json['category'] as String,
      description: json['description'] as String? ?? '',
      duration: (json['duration'] as num?)?.toInt() ?? 0,
      viewCount: (json['viewCount'] as num?)?.toInt() ?? 0,
      likeCount: (json['likeCount'] as num?)?.toInt() ?? 0,
      isBookmarked: json['isBookmarked'] as bool? ?? false,
      isDownloaded: json['isDownloaded'] as bool? ?? false,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'thumbnailUrl': thumbnailUrl,
      'videoUrl': videoUrl,
      'category': category,
      'description': description,
      'duration': duration,
      'viewCount': viewCount,
      'likeCount': likeCount,
      'isBookmarked': isBookmarked,
      'isDownloaded': isDownloaded,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  VideoModel copyWith({
    String? id,
    String? title,
    String? thumbnailUrl,
    String? videoUrl,
    String? category,
    String? description,
    int? duration,
    int? viewCount,
    int? likeCount,
    bool? isBookmarked,
    bool? isDownloaded,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return VideoModel(
      id: id ?? this.id,
      title: title ?? this.title,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      videoUrl: videoUrl ?? this.videoUrl,
      category: category ?? this.category,
      description: description ?? this.description,
      duration: duration ?? this.duration,
      viewCount: viewCount ?? this.viewCount,
      likeCount: likeCount ?? this.likeCount,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      isDownloaded: isDownloaded ?? this.isDownloaded,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

/// Playlist/Course Data Model
/// Represents a YouTube playlist as a course card
class PlaylistModel {
  final String id;
  final String title;
  final String thumbnailUrl;
  final int videoCount;
  final String channelTitle;

  const PlaylistModel({
    required this.id,
    required this.title,
    required this.thumbnailUrl,
    this.videoCount = 0,
    this.channelTitle = '',
  });

  factory PlaylistModel.fromJson(Map<String, dynamic> json) {
    final snippet = json['snippet'] ?? {};
    final contentDetails = json['contentDetails'] ?? {};
    final thumbnails = snippet['thumbnails'] ?? {};

    return PlaylistModel(
      id: json['id'] as String? ?? '',
      title: snippet['title'] as String? ?? '',
      thumbnailUrl: thumbnails['medium']?['url'] ??
          thumbnails['high']?['url'] ??
          thumbnails['default']?['url'] ??
          '',
      videoCount: (contentDetails['itemCount'] as num?)?.toInt() ?? 0,
      channelTitle: snippet['channelTitle'] as String? ?? '',
    );
  }
}

/// Category Data Model
class CategoryModel {
  final String id;
  final String name;
  final String icon;
  final String color;
  final int videoCount;

  const CategoryModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    this.videoCount = 0,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] as String,
      name: json['name'] as String,
      icon: json['icon'] as String,
      color: json['color'] as String,
      videoCount: (json['videoCount'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'color': color,
      'videoCount': videoCount,
    };
  }
}
