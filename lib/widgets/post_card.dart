import 'package:flutter/material.dart';
 
class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? imageUrl;
  final String? profileImageUrl;
  final String? postImagePath;
  final String? avatarPath;
  final bool hasImage;
 
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.imageUrl,
    this.profileImageUrl,
    this.postImagePath,
    this.avatarPath,
    this.hasImage = false,
  });
 
  @override
  State<PostCard> createState() => _PostCardState();
}
 
class _PostCardState extends State<PostCard> {
  bool isLiked = false;
  late int likes;
 
  final TextEditingController commentController =
      TextEditingController();
 
  final List<String> comments = [];
 
  @override
  void initState() {
    super.initState();
    likes = widget.numOfLikes;
  }
 
  @override
  void dispose() {
    commentController.dispose();
    super.dispose();
  }
 
  Widget buildImage(
    String? path, {
    double? width,
    double? height,
    bool isAvatar = false,
  }) {
    Widget fallback = Container(
      width: width,
      height: height,
      color: Colors.grey.shade200,
      child: Icon(
        isAvatar ? Icons.person : Icons.broken_image,
        color: Colors.grey,
      ),
    );
 
    if (path == null || path.trim().isEmpty) {
      return fallback;
    }
 
    if (path.startsWith('http://') ||
        path.startsWith('https://')) {
      return Image.network(
        path,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return fallback;
        },
      );
    }
 
    return Image.asset(
      path,
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return fallback;
      },
    );
  }
 
  void toggleLike() {
    setState(() {
      isLiked = !isLiked;
      likes += isLiked ? 1 : -1;
    });
  }
 
  void addComment() {
    if (commentController.text.trim().isEmpty) return;
 
    setState(() {
      comments.add(commentController.text.trim());
      commentController.clear();
    });
  }
 
  @override
  Widget build(BuildContext context) {
    final String? postImage =
        widget.imageUrl ?? widget.postImagePath;
 
    final String? profileImage =
        widget.profileImageUrl ?? widget.avatarPath;
 
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 5,
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipOval(
                  child: buildImage(
                    profileImage,
                    width: 45,
                    height: 45,
                    isAvatar: true,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.userName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            widget.date,
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(width: 5),
                          const Icon(
                            Icons.public,
                            size: 13,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz),
              ],
            ),
 
            const SizedBox(height: 12),
 
            Text(widget.postContent),
 
            const SizedBox(height: 10),
 
            if (postImage != null &&
                postImage.trim().isNotEmpty)
              buildImage(
                postImage,
                width: double.infinity,
                height: 220,
              ),
 
            const SizedBox(height: 10),
 
            Row(
              children: [
                const Icon(
                  Icons.thumb_up,
                  size: 16,
                  color: Colors.blue,
                ),
                const SizedBox(width: 5),
                Text('$likes'),
                const Spacer(),
                Text('${comments.length} comments'),
              ],
            ),
 
            const Divider(),
 
            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceAround,
              children: [
                TextButton.icon(
                  onPressed: toggleLike,
                  icon: Icon(
                    isLiked
                        ? Icons.thumb_up
                        : Icons.thumb_up_outlined,
                    color: isLiked
                        ? Colors.blue
                        : Colors.grey,
                  ),
                  label: Text(
                    'Like',
                    style: TextStyle(
                      color: isLiked
                          ? Colors.blue
                          : Colors.grey,
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: () {
                    FocusScope.of(context).unfocus();
                  },
                  icon: const Icon(
                    Icons.comment_outlined,
                    color: Colors.grey,
                  ),
                  label: const Text(
                    'Comment',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
                TextButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      const SnackBar(
                        content: Text('Share selected'),
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.share_outlined,
                    color: Colors.grey,
                  ),
                  label: const Text(
                    'Share',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ],
            ),
 
            const Divider(),
 
            for (final comment in comments)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const CircleAvatar(
                  child: Icon(Icons.person),
                ),
                title: Text(comment),
              ),
 
            Row(
              children: [
                const CircleAvatar(
                  radius: 16,
                  child: Icon(Icons.person, size: 18),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: commentController,
                    decoration: InputDecoration(
                      hintText: 'Write a comment...',
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding:
                          const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 8,
                      ),
                    ),
                    onSubmitted: (_) => addComment(),
                  ),
                ),
                IconButton(
                  onPressed: addComment,
                  icon: const Icon(
                    Icons.send,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
 
// Compatibility with Lab Activity 2
class NewsFeedCard extends PostCard {
  const NewsFeedCard({
    super.key,
    required super.userName,
    required super.postContent,
    required super.date,
    super.numOfLikes,
    super.hasImage,
    super.postImagePath,
    super.avatarPath,
    super.imageUrl,
    super.profileImageUrl,
  });
}