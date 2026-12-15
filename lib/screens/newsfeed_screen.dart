import 'package:flutter/material.dart';
 
import '../widgets/post_card.dart';
 
class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});
 
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey.shade200,
      child: ListView(
        padding: const EdgeInsets.symmetric(vertical: 5),
        children: const [
          PostCard(
            userName: 'Ian Joshua A. Ramores',
            postContent: 'Good morning, everyone!',
            numOfLikes: 120,
            date: 'December 15',
            profileImageUrl:
                'https://picsum.photos/id/64/200/200',
          ),
 
          PostCard(
            userName: 'Cyrus Robles',
            postContent: 'Enjoying the beautiful scenery!',
            numOfLikes: 95,
            date: 'December 15',
            imageUrl:
                'https://picsum.photos/id/1018/600/400',
            profileImageUrl:
                'https://picsum.photos/id/65/200/200',
          ),
 
          PostCard(
            userName: 'Justine Santos',
            postContent: 'Another day of learning Flutter.',
            numOfLikes: 87,
            date: 'December 14',
            profileImageUrl:
                'https://picsum.photos/id/91/200/200',
          ),
 
          PostCard(
            userName: 'Franklin Reyes',
            postContent: 'Look at this adorable dog!',
            numOfLikes: 150,
            date: 'December 14',
            imageUrl:
                'https://picsum.photos/id/237/600/400',
          ),
 
          PostCard(
            userName: 'Mark Acoba',
            postContent:
                'Working on our mobile programming activity.',
            numOfLikes: 75,
            date: 'December 13',
          ),
 
          PostCard(
            userName: 'Joshua Garcia',
            postContent: 'Testing local asset images.',
            numOfLikes: 65,
            date: 'December 13',
            imageUrl: 'assets/images/owl.jpg',
            profileImageUrl: 'assets/images/owl.jpg',
          ),
 
          PostCard(
            userName: 'John Cruz',
            postContent: 'Nature is the best therapy.',
            numOfLikes: 200,
            date: 'December 12',
            imageUrl:
                'https://picsum.photos/id/1015/600/400',
            profileImageUrl:
                'https://picsum.photos/id/1005/200/200',
          ),
 
          PostCard(
            userName: 'Michael Torres',
            postContent:
                'Finally completed our Flutter project!',
            numOfLikes: 115,
            date: 'December 12',
          ),
 
          PostCard(
            userName: 'Daniel Mendoza',
            postContent: 'Weekend adventures.',
            numOfLikes: 90,
            date: 'December 11',
            imageUrl:
                'https://picsum.photos/id/1036/600/400',
          ),
 
          PostCard(
            userName: 'Ian Joshua A. Ramores',
            postContent:
                'Learning how to build reusable Flutter widgets.',
            numOfLikes: 180,
            date: 'December 11',
            imageUrl:
                'https://picsum.photos/id/180/600/400',
            profileImageUrl:
                'https://picsum.photos/id/64/200/200',
          ),
        ],
      ),
    );
  }
}
 
// Compatibility with the previous class name.
class NewsfeedScreen extends NewsFeedScreen {
  const NewsfeedScreen({super.key});
}