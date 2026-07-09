class PostModel {
  const PostModel({
    required this.id,
    required this.authorId,
    required this.caption,
    required this.createdAt,
    this.location,
    this.hashtags = const [],
    this.mentions = const [],
    this.mediaUrls = const [],
    this.likesCount = 0,
    this.commentsCount = 0,
    this.savedCount = 0,
    this.isArchived = false,
  });

  final String id;
  final String authorId;
  final String caption;
  final DateTime createdAt;
  final String? location;
  final List<String> hashtags;
  final List<String> mentions;
  final List<String> mediaUrls;
  final int likesCount;
  final int commentsCount;
  final int savedCount;
  final bool isArchived;
}

