enum FeedType {
  text,
  image,
  video,
  quote,
  poll,
}

class FeedItem {
  final String id;
  final FeedType type;
  final String username;
  final String avatarUrl;
  final String content;
  final String? imageUrl;
  final String? videoThumbnail;
  final List<String>? pollOptions;
  final List<String>? tags;

  FeedItem({
    required this.id,
    required this.type,
    required this.username,
    required this.avatarUrl,
    required this.content,
    this.imageUrl,
    this.videoThumbnail,
    this.pollOptions,
    this.tags,
  });
}
