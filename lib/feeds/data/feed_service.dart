import 'dart:async';
import '../model/feed_item.dart';

class FeedService {
  Future<List<FeedItem>> loadFeeds() async {
    await Future.delayed(const Duration(milliseconds: 500));

    return [
      FeedItem(
        id: "1",
        type: FeedType.text,
        username: "Alice",
        avatarUrl: "https://i.pravatar.cc/150?img=5",
        content: "This is a text-only post with no media, just sharing thoughts.",
        tags: ["flutter", "dev"],
      ),
      FeedItem(
        id: "2",
        type: FeedType.image,
        username: "Bob",
        avatarUrl: "https://i.pravatar.cc/150?img=6",
        content: "Check out this photo!",
        imageUrl: "https://picsum.photos/400",
        tags: ["nature"],
      ),
      FeedItem(
        id: "3",
        type: FeedType.video,
        username: "Charlie",
        avatarUrl: "https://i.pravatar.cc/150?img=8",
        content: "My new YouTube video is out!",
        videoThumbnail: "https://picsum.photos/300/200",
      ),
      FeedItem(
        id: "4",
        type: FeedType.quote,
        username: "Diana",
        avatarUrl: "https://i.pravatar.cc/150?img=9",
        content: "“The only limit to our realization of tomorrow is our doubts of today.”",
      ),
      FeedItem(
        id: "5",
        type: FeedType.poll,
        username: "Ethan",
        avatarUrl: "https://i.pravatar.cc/150?img=10",
        content: "Which framework do you like more?",
        pollOptions: ["Flutter", "React Native", "Kotlin Multiplatform"],
      ),
    ];
  }
}
