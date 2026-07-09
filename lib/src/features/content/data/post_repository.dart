import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'post_model.dart';

final postRepositoryProvider = Provider<PostRepository>((ref) {
  return InMemoryPostRepository();
});

class CreatePostRequest {
  const CreatePostRequest({
    required this.authorId,
    required this.caption,
    this.location,
    this.hashtags = const [],
    this.mentions = const [],
    this.mediaUrls = const [],
  });

  final String authorId;
  final String caption;
  final String? location;
  final List<String> hashtags;
  final List<String> mentions;
  final List<String> mediaUrls;
}

abstract class PostRepository {
  Future<List<PostModel>> fetchFeed();

  Future<List<PostModel>> fetchPostsByAuthor(String authorId);

  Future<PostModel> createPost(CreatePostRequest request);
}

class InMemoryPostRepository implements PostRepository {
  final List<PostModel> _posts = [];

  @override
  Future<PostModel> createPost(CreatePostRequest request) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));

    final post = PostModel(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      authorId: request.authorId,
      caption: request.caption.trim(),
      createdAt: DateTime.now(),
      location: request.location?.trim().isEmpty == true
          ? null
          : request.location?.trim(),
      hashtags: request.hashtags,
      mentions: request.mentions,
      mediaUrls: request.mediaUrls,
    );

    _posts.insert(0, post);
    return post;
  }

  @override
  Future<List<PostModel>> fetchFeed() async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return List.unmodifiable(_posts.where((post) => !post.isArchived));
  }

  @override
  Future<List<PostModel>> fetchPostsByAuthor(String authorId) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return List.unmodifiable(
      _posts.where((post) => post.authorId == authorId && !post.isArchived),
    );
  }
}

