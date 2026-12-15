import 'package:flutter/material.dart';
 
import '../widgets/custom_info.dart';
 
class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});
 
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
 
      child: ListView(
        padding: const EdgeInsets.symmetric(
          vertical: 10,
        ),
 
        children: const [
          CustomInformation(
            name: 'Cyrus Robles',
            post: 'Liked your post.',
            description: '5 minutes ago',
            profileImageUrl:
                'https://picsum.photos/id/65/200/200',
            postImageUrl:
                'https://picsum.photos/id/237/600/400',
            numOfLikes: 200,
          ),
 
          CustomInformation(
            name: 'Justine Santos',
            post: 'Commented on your photo.',
            description: '10 minutes ago',
            profileImageUrl:
                'https://picsum.photos/id/91/200/200',
            postImageUrl:
                'assets/images/christmas_post.png',
            numOfLikes: 150,
          ),
 
          CustomInformation(
            name: 'Mark Acoba',
            post: 'Started following you.',
            description: '15 minutes ago',
          ),
 
          CustomInformation(
            name: 'Franklin Reyes',
            post: 'Shared your post.',
            description: '20 minutes ago',
            profileImageUrl:
                'https://picsum.photos/id/1005/200/200',
          ),
 
          CustomInformation(
            name: 'John Cruz',
            post: 'Sent you a friend request.',
            description: '30 minutes ago',
          ),
 
          CustomInformation(
            name: 'Michael Torres',
            post: 'Reacted to your photo.',
            description: '45 minutes ago',
            profileImageUrl: 'assets/images/owl.jpg',
            postImageUrl: 'assets/images/ian_pfp.jpg',
            numOfLikes: 120,
          ),
 
          CustomInformation(
            name: 'Daniel Mendoza',
            post: 'Mentioned you in a comment.',
            description: '1 hour ago',
          ),
 
          CustomInformation(
            name: 'Joshua Garcia',
            post: 'Liked your profile picture.',
            description: '2 hours ago',
            postImageUrl: 'assets/images/ian_pfp.jpg',
            numOfLikes: 250,
          ),
 
          CustomInformation(
            name: 'National University',
            post: 'Posted a new announcement.',
            description: '3 hours ago',
            profileImageUrl:
                'assets/images/NUCCITLogo_Black.png',
          ),
 
          CustomInformation(
            name: 'Patrick Reyes',
            post: 'Sent you a message.',
            description: '4 hours ago',
          ),
 
          CustomInformation(
            name: 'James Flores',
            post: 'Liked your comment.',
            description: '5 hours ago',
          ),
 
          CustomInformation(
            name: 'Christian Ramos',
            post: 'Accepted your friend request.',
            description: '6 hours ago',
          ),
 
          CustomInformation(
            name: 'Andrea Santos',
            post: 'Commented on your post.',
            description: '7 hours ago',
            profileImageUrl:
                'https://picsum.photos/id/1027/200/200',
          ),
 
          CustomInformation(
            name: 'Angela Cruz',
            post: 'Started following you.',
            description: '8 hours ago',
          ),
 
          CustomInformation(
            name: 'Nicole Garcia',
            post: 'Reacted to your photo.',
            description: '9 hours ago',
          ),
 
          CustomInformation(
            name: 'Robert Mendoza',
            post: 'Tagged you in a post.',
            description: '10 hours ago',
          ),
 
          CustomInformation(
            name: 'Mobile Programming',
            post: 'Lab Activity 4 is now available.',
            description: 'Yesterday',
            profileImageUrl:
                'assets/images/NUCCITLogo_Black.png',
          ),
 
          CustomInformation(
            name: 'Kevin Reyes',
            post: 'Shared your photo.',
            description: 'Yesterday',
            postImageUrl:
                'assets/images/christmas_post.png',
          ),
 
          CustomInformation(
            name: 'David Flores',
            post: 'Liked your post.',
            description: 'Yesterday',
          ),
 
          CustomInformation(
            name: 'Tambayan',
            post: 'Welcome to Lab Activity 4!',
            description: 'Yesterday',
            profileImageUrl:
                'assets/images/ian_pfp.jpg',
          ),
        ],
      ),
    );
  }
}