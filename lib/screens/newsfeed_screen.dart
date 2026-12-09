import 'package:flutter/material.dart';

import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        // Post without an image
        NewsFeedCard(
          userName: 'Ian Joshua Ramores',
          postContent: 'Yeah good game',
          numOfLikes: 100,
          date: 'October 11',
          profileImagePath: 'assets/images/ian.jpg',
        ),
        // Post with an image
        NewsFeedCard(
          userName: 'Justine Ty',
          postContent: 'Tara gta rp',
          numOfLikes: 340,
          date: 'December 2',
          profileImagePath: 'assets/images/Manny-Pacquiao_NYE.jpg',
          imagePath: 'assets/images/christmas_post.png',
        ),
        NewsFeedCard(
          userName: 'Kim Ty',
          postContent: 'Looking for study partners.',
          numOfLikes: 234,
          date: 'December 12',
          profileImagePath: 'assets/images/Manny-Pacquiao_NYE.jpg',
          imagePath: 'assets/images/christmas_post.png',
        ),
        NewsFeedCard(
          userName: 'Kyle Andrei',
          postContent: 'A sneak peek at our capstone project.',
          numOfLikes: 245,
          date: 'December 15',
          profileImagePath: 'assets/images/Manny-Pacquiao_NYE.jpg',
          imagePath: 'assets/images/christmas_post.png',
        ),
        NewsFeedCard(
          userName: 'Raleigh Cruz',
          postContent: 'Good luck for the final practical exam!',
          numOfLikes: 344,
          date: 'December 20',
          profileImagePath: 'assets/images/Manny-Pacquiao_NYE.jpg',
          imagePath: 'assets/images/christmas_post.png',
        ),
        NewsFeedCard(
          userName: 'Rob Ert',
          postContent: 'Looking for part-time job opportunities.',
          numOfLikes: 123,
          date: 'December 25',
          profileImagePath: 'assets/images/Manny-Pacquiao_NYE.jpg',
          imagePath: 'assets/images/christmas_post.png',
        ),
        NewsFeedCard(
          userName: 'Jhon Ray',
          postContent: 'One more photo album for the year!',
          numOfLikes: 222,
          date: 'December 30',
          profileImagePath: 'assets/images/Manny-Pacquiao_NYE.jpg',
          imagePath: 'assets/images/christmas_post.png',
        ),
        NewsFeedCard(
          userName: 'Clarence Justin',
          postContent: 'Kick off for the playoff season!',
          numOfLikes: 422,
          date: 'January 2',
          profileImagePath: 'assets/images/Manny-Pacquiao_NYE.jpg',
          imagePath: 'assets/images/christmas_post.png',
        ),
        NewsFeedCard(
          userName: 'Kurt Sagmit ',
          postContent: 'College life is the best life!',
          numOfLikes: 167,
          date: 'January 10',
          profileImagePath: 'assets/images/Manny-Pacquiao_NYE.jpg',
          imagePath: 'assets/images/christmas_post.png',
        ),
        NewsFeedCard(
          userName: 'Gab Fernandez',
          postContent: 'Passing the torch to the next generation!',
          numOfLikes: 301,
          date: 'January 15',
          profileImagePath: 'assets/images/Manny-Pacquiao_NYE.jpg',
          imagePath: 'assets/images/christmas_post.png',
        ),
      ],
    );
  }
}
