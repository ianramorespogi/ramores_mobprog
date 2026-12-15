import 'package:flutter/material.dart';
 
import '../widgets/custom_text.dart';
 
class DetailScreen extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? imageUrl;
  final String? profileImageUrl;
 
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.imageUrl,
    this.profileImageUrl,
  });
 
  @override
  State<DetailScreen> createState() => _DetailScreenState();
}
 
class _DetailScreenState extends State<DetailScreen> {
  late int likes;
  bool isLiked = false;
 
  final TextEditingController commentController =
      TextEditingController();
 
  final List<String> comments = [];
 
  static const Color primaryColor = Color(0xFF1877F2);
 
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
 
  void toggleLike() {
    setState(() {
      isLiked = !isLiked;
      likes += isLiked ? 1 : -1;
    });
  }
 
  void addComment() {
    final comment = commentController.text.trim();
 
    if (comment.isEmpty) return;
 
    setState(() {
      comments.add(comment);
      commentController.clear();
    });
  }
 
  Widget buildImage(
    String? path, {
    double? width,
    double? height,
    bool isAvatar = false,
  }) {
    final fallback = Container(
      width: width,
      height: height,
      color: Colors.grey.shade200,
      child: Icon(
        isAvatar ? Icons.person : Icons.broken_image,
        color: Colors.grey,
        size: isAvatar ? 25 : 40,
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
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
 
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        centerTitle: true,
        title: CustomText(
          text: widget.userName,
          fontSize: 20,
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
 
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // POST IMAGE
            if (widget.imageUrl != null &&
                widget.imageUrl!.trim().isNotEmpty)
              buildImage(
                widget.imageUrl,
                width: double.infinity,
                height: 300,
              ),
 
            const SizedBox(height: 15),
 
            // PROFILE INFORMATION
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
              ),
              child: Row(
                children: [
                  ClipOval(
                    child: buildImage(
                      widget.profileImageUrl,
                      width: 50,
                      height: 50,
                      isAvatar: true,
                    ),
                  ),
 
                  const SizedBox(width: 10),
 
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: widget.userName,
                          fontSize: 18,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
 
                        Row(
                          children: [
                            CustomText(
                              text: widget.date,
                              fontSize: 12,
                              color: Colors.grey,
                            ),
 
                            const SizedBox(width: 5),
 
                            const Icon(
                              Icons.public,
                              color: Colors.grey,
                              size: 14,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
 
                  const Icon(Icons.more_horiz),
                ],
              ),
            ),
 
            const SizedBox(height: 15),
 
            // POST CONTENT
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
              ),
              child: CustomText(
                text: widget.postContent,
                fontSize: 16,
                color: Colors.black,
              ),
            ),
 
            const SizedBox(height: 20),
 
            // NUMBER OF LIKES AND COMMENTS
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.thumb_up,
                    size: 17,
                    color: primaryColor,
                  ),
 
                  const SizedBox(width: 5),
 
                  Text('$likes'),
 
                  const Spacer(),
 
                  Text('${comments.length} comments'),
                ],
              ),
            ),
 
            const Divider(),
 
            // LIKE, COMMENT AND SHARE BUTTONS
            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceEvenly,
              children: [
                TextButton.icon(
                  onPressed: toggleLike,
                  icon: Icon(
                    isLiked
                        ? Icons.thumb_up
                        : Icons.thumb_up_outlined,
                    color: isLiked
                        ? primaryColor
                        : Colors.grey,
                  ),
                  label: Text(
                    isLiked ? 'Liked' : 'Like',
                    style: TextStyle(
                      color: isLiked
                          ? primaryColor
                          : Colors.grey,
                    ),
                  ),
                ),
 
                TextButton.icon(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: const Text(
                            'Write a comment',
                          ),
                          content: TextField(
                            controller: commentController,
                            autofocus: true,
                            decoration:
                                const InputDecoration(
                              hintText: 'Comment...',
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: const Text('Cancel'),
                            ),
 
                            TextButton(
                              onPressed: () {
                                addComment();
                                Navigator.pop(context);
                              },
                              child: const Text('Post'),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  icon: const Icon(
                    Icons.comment_outlined,
                    color: Colors.grey,
                  ),
                  label: const Text(
                    'Comment',
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ),
 
                TextButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Share selected',
                        ),
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.share_outlined,
                    color: Colors.grey,
                  ),
                  label: const Text(
                    'Share',
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
 
            const Divider(),
 
            // COMMENTS SECTION
            for (final comment in comments)
              ListTile(
                leading: const CircleAvatar(
                  child: Icon(Icons.person),
                ),
                title: const Text(
                  'Ian Joshua A. Ramores',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(comment),
              ),
 
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  ClipOval(
                    child: buildImage(
                      'assets/images/ian_pfp.jpg',
                      width: 35,
                      height: 35,
                      isAvatar: true,
                    ),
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
                      color: primaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}