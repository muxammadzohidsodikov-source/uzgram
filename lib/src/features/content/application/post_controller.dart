import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/post_model.dart';
import '../data/post_repository.dart';

final postControllerProvider =
    AsyncNotifierProvider<PostController, List<PostModel>>(PostController.new);

class PostController extends AsyncNotifier<List<PostModel>> {
  PostRepository get _repository => ref.read(postRepositoryProvider);

  @override
  Future<List<PostModel>> build() {
    return _repository.fetchFeed();
  }

  Future<void> refreshFeed() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_repository.fetchFeed);
  }

  Future<void> createPost(CreatePostRequest request) async {
    final previous = state.valueOrNull ?? const <PostModel>[];
    state = const AsyncLoading();
    try {
      final posts = await _repository.createPost(request);
      final updatedFeed = await _repository.fetchFeed();
      state = AsyncData(updatedFeed);
      if (posts.id.isEmpty) {
        state = AsyncData(previous);
      }
    } catch (error, stackTrace) {
      state = AsyncData(previous);
      state = AsyncError(error, stackTrace);
      rethrow;
    }
  }
}

final profilePostsProvider =
    FutureProvider.family<List<PostModel>, String>((ref, authorId) {
  return ref.watch(postRepositoryProvider).fetchPostsByAuthor(authorId);
});

