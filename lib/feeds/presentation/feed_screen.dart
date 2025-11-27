import 'package:flutter/material.dart';
import '../data/feed_service.dart';
import '../model/feed_item.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  final FeedService _service = FeedService();
  List<FeedItem> _items = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadFeeds();
  }

  Future<void> _loadFeeds() async {
    final data = await _service.loadFeeds();
    setState(() {
      _items = data;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Feeds")),
      body: RefreshIndicator(
        onRefresh: _loadFeeds,
        child: ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: _items.length,
          itemBuilder: (context, index) => _buildFeedCard(_items[index]),
        ),
      ),
    );
  }

  Widget _buildFeedCard(FeedItem item) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(item),         // widget 1
            const SizedBox(height: 10),
            _content(item),        // widget 2-7 depending on type
            const SizedBox(height: 10),
            if (item.tags != null) _tags(item.tags!), // widget 8
            const SizedBox(height: 12),
            _actions(),            // widget 9
            const Divider(),       // widget 10
            _footer(),             // widget 11
          ],
        ),
      ),
    );
  }

  // ---------------------------
  // Widgets
  // ---------------------------

  Widget _header(FeedItem item) {
    return Row(
      children: [
        CircleAvatar(
          backgroundImage: NetworkImage(item.avatarUrl),
          radius: 22,
        ),
        const SizedBox(width: 10),
        Text(
          item.username,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ],
    );
  }

  Widget _content(FeedItem item) {
    switch (item.type) {
      case FeedType.text:
        return Text(item.content);

      case FeedType.image:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item.content),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(item.imageUrl!, height: 200, fit: BoxFit.cover),
            ),
          ],
        );

      case FeedType.video:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item.content),
            const SizedBox(height: 10),
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    item.videoThumbnail!,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned.fill(
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: const BoxDecoration(
                        color: Colors.black54,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.play_arrow, size: 40, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );

      case FeedType.quote:
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.grey.shade200,
          ),
          child: Text(
            item.content,
            style: const TextStyle(fontStyle: FontStyle.italic, fontSize: 16),
          ),
        );

      case FeedType.poll:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item.content),
            const SizedBox(height: 8),
            ...item.pollOptions!.map((option) {
              return ListTile(
                title: Text(option),
                leading: const Icon(Icons.how_to_vote),
                onTap: () {},
              );
            }).toList(),
          ],
        );
    }
  }

  Widget _tags(List<String> tags) {
    return Wrap(
      spacing: 6,
      children: tags
          .map((t) => Chip(
                label: Text(t),
                padding: const EdgeInsets.symmetric(horizontal: 6),
              ))
          .toList(),
    );
  }

  Widget _actions() {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.thumb_up_outlined),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.comment_outlined),
          onPressed: () {},
        ),
        const Spacer(),
        IconButton(
          icon: const Icon(Icons.share_outlined),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _footer() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Text("2h ago", style: TextStyle(color: Colors.grey)),
        Text("Viewed by 120", style: TextStyle(color: Colors.grey)),
      ],
    );
  }
}
