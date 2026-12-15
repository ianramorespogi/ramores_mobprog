import 'package:flutter/material.dart';
 
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';
 
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
 
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}
 
class _ProfileScreenState extends State<ProfileScreen> {
  final String profileName = 'Ian Joshua A. Ramores';
 
  final String profileImage = 'assets/images/ian_pfp.jpg';
 
  final String coverImage =
      'https://picsum.photos/id/1018/800/400';
 
  int followers = 1250;
  int following = 350;
 
  int selectedTab = 0;
  bool isFollowing = false;
 
  static const Color primaryColor = Color(0xFF1877F2);
 
  Widget buildImage(
    String? path, {
    double? width,
    double? height,
    bool isAvatar = false,
  }) {
    final fallback = Container(
      width: width,
      height: height,
      color: Colors.grey.shade300,
      child: Icon(
        isAvatar ? Icons.person : Icons.image,
        size: 40,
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
 
  void toggleFollow() {
    setState(() {
      isFollowing = !isFollowing;
      followers += isFollowing ? 1 : -1;
    });
  }
 
  void showMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Messaging feature coming soon!'),
      ),
    );
  }
 
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // COVER PHOTO AND PROFILE PICTURE
 
            Stack(
              clipBehavior: Clip.none,
              children: [
                buildImage(
                  coverImage,
                  width: double.infinity,
                  height: 200,
                ),
 
                Positioned(
                  bottom: -50,
                  left: 16,
                  child: Stack(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: ClipOval(
                          child: buildImage(
                            profileImage,
                            width: 100,
                            height: 100,
                            isAvatar: true,
                          ),
                        ),
                      ),
 
                      const Positioned(
                        right: 0,
                        bottom: 0,
                        child: CircleAvatar(
                          radius: 16,
                          backgroundColor: Color(0xFFE4E6EB),
                          child: Icon(
                            Icons.camera_alt,
                            size: 18,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
 
            const SizedBox(height: 60),
 
            // PROFILE INFORMATION
 
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    profileName,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
 
                  const SizedBox(height: 8),
 
                  Row(
                    children: [
                      Text(
                        '$followers',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
 
                      const Text(
                        ' followers',
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),
 
                      const SizedBox(width: 8),
 
                      const Text('•'),
 
                      const SizedBox(width: 8),
 
                      Text(
                        '$following',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
 
                      const Text(
                        ' following',
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
 
                  const SizedBox(height: 12),
 
                  const Text(
                    'IT Student | Mobile Programming | National University',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                    ),
                  ),
 
                  const SizedBox(height: 16),
 
                  // FOLLOW AND MESSAGE BUTTONS
 
                  Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    children: [
                      CustomButton(
                        buttonName:
                            isFollowing ? 'Following' : 'Follow',
                        buttonType: 'elevated',
                        fontColor: primaryColor,
                        onPressed: toggleFollow,
                      ),
 
                      CustomButton(
                        buttonName: 'Message',
                        buttonType: 'outlined',
                        onPressed: showMessage,
                      ),
                    ],
                  ),
                ],
              ),
            ),
 
            const SizedBox(height: 15),
 
            const Divider(thickness: 1),
 
            // PROFILE TABS
 
            Row(
              children: [
                buildTab('Posts', 0),
                buildTab('About', 1),
                buildTab('Photos', 2),
              ],
            ),
 
            const Divider(height: 1),
 
            // SELECTED TAB CONTENT
 
            if (selectedTab == 0)
              buildPosts()
            else if (selectedTab == 1)
              buildAbout()
            else
              buildPhotos(),
          ],
        ),
      ),
    );
  }
 
  // TAB BUTTON
 
  Widget buildTab(String title, int index) {
    final bool isSelected = selectedTab == index;
 
    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            selectedTab = index;
          });
        },
 
        child: Container(
          padding: const EdgeInsets.symmetric(
            vertical: 14,
          ),
 
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isSelected
                    ? primaryColor
                    : Colors.transparent,
                width: 3,
              ),
            ),
          ),
 
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: isSelected
                  ? primaryColor
                  : Colors.grey,
            ),
          ),
        ),
      ),
    );
  }
 
  // POSTS TAB
 
  Widget buildPosts() {
    return Container(
      color: const Color(0xFFF0F2F5),
 
      child: Column(
        children: [
          PostCard(
            userName: profileName,
            postContent:
                'Finally finished our Flutter Lab Activity 4!',
            numOfLikes: 120,
            date: 'December 15',
            profileImageUrl: profileImage,
          ),
 
          PostCard(
            userName: profileName,
            postContent:
                'Exploring Flutter interactive widgets and navigation.',
            numOfLikes: 98,
            date: 'December 14',
            imageUrl:
                'https://picsum.photos/id/180/600/400',
            profileImageUrl: profileImage,
          ),
 
          PostCard(
            userName: profileName,
            postContent:
                'Testing local asset images in my Flutter application.',
            numOfLikes: 75,
            date: 'December 13',
            imageUrl: 'assets/images/owl.jpg',
            profileImageUrl: profileImage,
          ),
 
          PostCard(
            userName: profileName,
            postContent:
                'Another productive day at National University!',
            numOfLikes: 150,
            date: 'December 12',
            profileImageUrl: profileImage,
          ),
        ],
      ),
    );
  }
 
  // ABOUT TAB
  // isProfile prevents navigation to DetailScreen.
 
  Widget buildAbout() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
 
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'About Me',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
 
          CustomInformation(
            name: 'Education',
            post: 'National University',
            description:
                'Bachelor of Science in Information Technology',
            isProfile: true,
            icon: Icon(
              Icons.school,
              size: 35,
              color: Colors.grey,
            ),
          ),
 
          CustomInformation(
            name: 'Course',
            post: 'BS Information Technology',
            description: 'Mobile and Web Applications',
            isProfile: true,
            icon: Icon(
              Icons.computer,
              size: 35,
              color: Colors.grey,
            ),
          ),
 
          CustomInformation(
            name: 'Lives in',
            post: 'Manila, Philippines',
            description: 'Current city',
            isProfile: true,
            icon: Icon(
              Icons.location_on,
              size: 35,
              color: Colors.grey,
            ),
          ),
 
          CustomInformation(
            name: 'Hobbies',
            post: 'Gaming and Programming',
            description:
                'Interested in technology and software development',
            isProfile: true,
            icon: Icon(
              Icons.sports_esports,
              size: 35,
              color: Colors.grey,
            ),
          ),
 
          CustomInformation(
            name: 'Skills',
            post: 'Flutter, Dart, and Java',
            description: 'Mobile application development',
            isProfile: true,
            icon: Icon(
              Icons.code,
              size: 35,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
 
  // PHOTOS TAB
 
  Widget buildPhotos() {
    final List<String> photos = [
      'assets/images/ian_pfp.jpg',
      'assets/images/ian.jpg',
      'assets/images/christmas_post.png',
      'assets/images/owl.jpg',
      'https://picsum.photos/id/237/400/400',
      'https://picsum.photos/id/1025/400/400',
      'https://picsum.photos/id/1074/400/400',
      'https://picsum.photos/id/1018/400/400',
    ];
 
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(10),
      crossAxisCount: 2,
      crossAxisSpacing: 8,
      mainAxisSpacing: 8,
 
      children: photos.map((photo) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: buildImage(photo),
        );
      }).toList(),
    );
  }
}