import 'dart:math';

import 'package:flutter/material.dart';

import '../widgets/notification.dart' as notif;

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  static const _posts = [
    _NotificationPost('Ian Joshua Ramores', 'Yeah gg', 'March 18'),
    _NotificationPost('Kim Ty', 'Tara gta rp', 'April 21'),
    _NotificationPost('Hanna Ella', 'Looking for part-time job', 'April 23'),
    _NotificationPost('Matty', 'Tara roadtrip.', 'June 21'),
    _NotificationPost('Mico', 'Looking for study partners.', 'July 29'),
    _NotificationPost('Jian', 'Photos from school events.', 'August 15'),
    _NotificationPost(
      'Rafael',
      'Thanks for helping me with my project.',
      'August 20',
    ),
    _NotificationPost('Kyle', 'A sneak peek at our project.', 'September 10'),
    _NotificationPost(
      'Raleigh',
      'Good luck on the final exam!',
      'September 15',
    ),
    _NotificationPost('Angelo', 'One more photo for the album.', 'October 5'),
    _NotificationPost('Sofia', 'Just shared a new update.', 'October 8'),
    _NotificationPost(
      'Liam',
      'Want to study together this weekend?',
      'October 12',
    ),
    _NotificationPost('Ava', 'Thanks for the kind words!', 'October 16'),
    _NotificationPost('Noah', 'Anyone up for a game later?', 'October 20'),
    _NotificationPost('Mia', 'Here are the notes from class.', 'October 24'),
    _NotificationPost('Ethan', 'That was a great day out.', 'October 28'),
    _NotificationPost(
      'Isabella',
      'Happy birthday! Hope you have fun.',
      'November 2',
    ),
    _NotificationPost('Lucas', 'Check out this new playlist.', 'November 6'),
    _NotificationPost('Amara', 'See you at the event tomorrow.', 'November 10'),
    _NotificationPost(
      'Gabriel',
      'I sent you the project details.',
      'November 14',
    ),
  ];

  late final List<_NotificationPost> _notifications =
      List<_NotificationPost>.of(_posts)..shuffle(Random());

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: _notifications.length,
      separatorBuilder: (context, index) => const SizedBox(height: 4),
      itemBuilder: (context, index) {
        final post = _notifications[index];

        return notif.Notification(
          name: post.name,
          post: post.content,
          description: 'Posted on ${post.date}',
        );
      },
    );
  }
}

class _NotificationPost {
  const _NotificationPost(this.name, this.content, this.date);

  final String name;
  final String content;
  final String date;
}
