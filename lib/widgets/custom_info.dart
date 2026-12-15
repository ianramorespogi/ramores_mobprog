import 'package:flutter/material.dart';
 
import '../screens/detail_screen.dart';
 
class CustomInformation extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String date;
  final int numOfLikes;
  final String? imageUrl;
  final String? profileImageUrl;
  final String? postImageUrl;
  final Widget? icon;
  final bool isProfile;
 
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.date = '',
    this.numOfLikes = 0,
    this.imageUrl,
    this.profileImageUrl,
    this.postImageUrl,
    this.icon,
    this.isProfile = false,
  });
 
  Widget buildLeading() {
    final String? path =
        profileImageUrl ?? imageUrl;
 
    const fallback = CircleAvatar(
      radius: 25,
      backgroundColor: Color(0xFFE4E6EB),
      child: Icon(
        Icons.person,
        color: Colors.grey,
        size: 28,
      ),
    );
 
    if (path == null || path.trim().isEmpty) {
      if (isProfile && icon != null) {
        return icon!;
      }
 
      return fallback;
    }
 
    if (path.startsWith('http://') ||
        path.startsWith('https://')) {
      return ClipOval(
        child: Image.network(
          path,
          width: 50,
          height: 50,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return fallback;
          },
        ),
      );
    }
 
    return ClipOval(
      child: Image.asset(
        path,
        width: 50,
        height: 50,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return fallback;
        },
      ),
    );
  }
 
  void openDetailScreen(BuildContext context) {
    if (isProfile) return;
 
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          userName: name,
          postContent: post,
          date: date.isEmpty ? description : date,
          numOfLikes: numOfLikes,
          imageUrl: postImageUrl,
          profileImageUrl:
              profileImageUrl ?? imageUrl,
        ),
      ),
    );
  }
 
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isProfile
          ? null
          : () => openDetailScreen(context),
 
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
 
        child: Row(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            // PROFILE IMAGE OR FALLBACK ICON
            buildLeading(),
 
            const SizedBox(width: 12),
 
            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
 
                  const SizedBox(height: 3),
 
                  Text(
                    post,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black,
                    ),
                  ),
 
                  const SizedBox(height: 3),
 
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
 
                  if (date.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 5,
                      ),
                      child: Text(
                        date,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                ],
              ),
            ),
 
            if (!isProfile)
              const Icon(
                Icons.more_horiz,
                color: Colors.grey,
              ),
          ],
        ),
      ),
    );
  }
}