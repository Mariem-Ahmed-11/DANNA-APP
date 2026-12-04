import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/demo_community.dart';

/// In-memory community feed for the design preview. Nothing is persisted or
/// sent to a backend; posts and comments reset with the session.
class CommunityNotifier extends Notifier<List<CommunityPost>> {
  int _nextPostId = 100;
  int _nextCommentId = 1000;

  @override
  List<CommunityPost> build() => demoCommunityPosts;

  CommunityPost? postById(int id) {
    for (final post in state) {
      if (post.id == id) return post;
    }
    return null;
  }

  void toggleLike(int postId) {
    state = <CommunityPost>[
      for (final post in state)
        if (post.id == postId)
          post.copyWith(
            liked: !post.liked,
            likes: post.liked ? post.likes - 1 : post.likes + 1,
          )
        else
          post,
    ];
  }

  void addPost({required CommunityTopic topic, required CommunityText body}) {
    final post = CommunityPost(
      id: _nextPostId++,
      author: const CommunityText(en: '', ar: ''),
      topic: topic,
      body: body,
      timeLabel: const CommunityText(en: '', ar: ''),
      likes: 0,
      isSample: false,
      isMine: true,
    );
    state = <CommunityPost>[post, ...state];
  }

  void addComment(int postId, CommunityText body) {
    state = <CommunityPost>[
      for (final post in state)
        if (post.id == postId)
          post.copyWith(
            comments: <CommunityComment>[
              ...post.comments,
              CommunityComment(
                id: _nextCommentId++,
                author: const CommunityText(en: '', ar: ''),
                body: body,
                isMine: true,
              ),
            ],
          )
        else
          post,
    ];
  }
}

final communityProvider =
    NotifierProvider<CommunityNotifier, List<CommunityPost>>(
      CommunityNotifier.new,
    );
