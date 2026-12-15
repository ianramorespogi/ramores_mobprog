import 'package:flutter/material.dart';
 
import '../widgets/custom_info.dart';
 
class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});
 
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView(
        padding: const EdgeInsets.symmetric(vertical: 10),
        children: const [
          CustomInformation(
            name: 'Cyrus Robles',
            post: 'Liked your post.',
            description: '5 minutes ago',
            imageUrl:
                'https://picsum.photos/id/64/200/200',
          ),
 
          CustomInformation(
            name: 'Justine Santos',
            post: 'Commented on your photo.',
            description: '10 minutes ago',
            imageUrl:
                'https://picsum.photos/id/65/200/200',
          ),
 
          CustomInformation(
            name: 'Mark Acoba',
            post: 'Started following you.',
            description: '15 minutes ago',
            icon: Icon(
              Icons.person_add,
              color: Colors.blue,
              size: 35,
            ),
          ),
 
          CustomInformation(
            name: 'Franklin Reyes',
            post: 'Shared your post.',
            description: '20 minutes ago',
            imageUrl:
                'https://picsum.photos/id/91/200/200',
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
            imageUrl: 'assets/images/owl.jpg',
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
            imageUrl:
                'https://picsum.photos/id/1005/200/200',
          ),
 
          CustomInformation(
            name: 'National University',
            post: 'Posted a new announcement.',
            description: '3 hours ago',
            icon: Icon(
              Icons.school,
              size: 35,
              color: Colors.blue,
            ),
          ),
 
          CustomInformation(
            name: 'Patrick Reyes',
            post: 'Sent you a message.',
            description: '4 hours ago',
            icon: Icon(
              Icons.message,
              color: Colors.blue,
              size: 35,
            ),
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
            imageUrl:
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
            post: 'A new laboratory activity is available.',
            description: 'Yesterday',
            icon: Icon(
              Icons.code,
              size: 35,
              color: Colors.blue,
            ),
          ),
 
          CustomInformation(
            name: 'Kevin Reyes',
            post: 'Shared your photo.',
            description: 'Yesterday',
          ),
 
          CustomInformation(
            name: 'David Flores',
            post: 'Liked your post.',
            description: 'Yesterday',
          ),
 
          CustomInformation(
            name: 'Tambayan',
            post: 'Welcome to your updated profile!',
            description: 'Yesterday',
            icon: Icon(
              Icons.notifications,
              color: Colors.blue,
              size: 35,
            ),
          ),
        ],
      ),
    );
  }
}