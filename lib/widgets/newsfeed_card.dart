import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_text.dart';
import 'post_actions.dart';
import 'profile_avatar.dart';
class NewsFeedCard extends StatefulWidget {
 final String userName;
 final String postContent;
 final String date;
 final int numOfLikes;
 final String? imagePath;
 final String? profileImagePath;
 const NewsFeedCard({
   super.key,
   required this.userName,
   required this.postContent,
   required this.date,
   this.numOfLikes = 0,
   this.imagePath,
   this.profileImagePath,
 });
 @override
 State<NewsFeedCard> createState() => _NewsFeedCardState();
}
class _NewsFeedCardState extends State<NewsFeedCard> {
 final TextEditingController _commentController =
     TextEditingController();
 final FocusNode _commentFocusNode = FocusNode();
 final List<String> _comments = [];
 bool _showComments = false;
 void _focusCommentInput() {
   _commentFocusNode.requestFocus();
 }
 void _submitComment() {
   final String comment = _commentController.text.trim();
   if (comment.isEmpty) {
     _focusCommentInput();
     return;
   }
   setState(() {
     _comments.add(comment);
     _showComments = true;
   });
   _commentController.clear();
   _focusCommentInput();
 }
 @override
 void dispose() {
   _commentController.dispose();
   _commentFocusNode.dispose();
   super.dispose();
 }
 @override
 Widget build(BuildContext context) {
   return Card(
     margin: EdgeInsets.all(ScreenUtil().setSp(10)),
     child: Padding(
       padding: EdgeInsets.all(ScreenUtil().setSp(10)),
       child: Column(
         crossAxisAlignment: CrossAxisAlignment.start,
         children: [
           // Post author.
           Row(
             children: [
               ProfileAvatar(
                 imagePath: widget.profileImagePath,
               ),
               SizedBox(
                 width: ScreenUtil().setWidth(10),
               ),
               Expanded(
                 child: Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                     CustomFont(
                       text: widget.userName,
                       fontSize: ScreenUtil().setSp(15),
                       color: Colors.black,
                       fontWeight: FontWeight.bold,
                     ),
                     Row(
                       children: [
                         Flexible(
                           child: CustomFont(
                             text: widget.date,
                             fontSize: ScreenUtil().setSp(12),
                             color: Colors.grey,
                           ),
                         ),
                         SizedBox(
                           width: ScreenUtil().setWidth(3),
                         ),
                         Icon(
                           Icons.public,
                           color: Colors.grey,
                           size: ScreenUtil().setSp(15),
                         ),
                       ],
                     ),
                   ],
                 ),
               ),
               const Icon(Icons.more_horiz),
             ],
           ),
           SizedBox(
             height: ScreenUtil().setHeight(5),
           ),
           // Post content.
           CustomFont(
             text: widget.postContent,
             fontSize: ScreenUtil().setSp(12),
             color: Colors.black,
           ),
           SizedBox(
             height: ScreenUtil().setHeight(5),
           ),
           // Optional post image.
           if (widget.imagePath != null)
             ClipRRect(
               borderRadius: BorderRadius.circular(
                 ScreenUtil().setSp(8),
               ),
               child: Image.asset(
                 widget.imagePath!,
                 width: double.infinity,
                 height: ScreenUtil().setHeight(220),
                 fit: BoxFit.cover,
                 errorBuilder: (context, error, stackTrace) {
                   return Container(
                     height: ScreenUtil().setHeight(220),
                     color: Colors.grey[300],
                     alignment: Alignment.center,
                     child: const Icon(
                       Icons.broken_image,
                       color: Colors.grey,
                     ),
                   );
                 },
               ),
             ),
           // Comment button now focuses the input.
           PostActions(
             numOfLikes: widget.numOfLikes,
             onCommentPressed: _focusCommentInput,
           ),
           SizedBox(
             height: ScreenUtil().setHeight(5),
           ),
           // Editable comment input.
           Row(
             crossAxisAlignment: CrossAxisAlignment.center,
             children: [
               const ProfileAvatar(radius: 14),
               SizedBox(
                 width: ScreenUtil().setWidth(10),
               ),
               Expanded(
                 child: TextField(
                   controller: _commentController,
                   focusNode: _commentFocusNode,
                   textInputAction: TextInputAction.send,
                   style: TextStyle(
                     fontSize: ScreenUtil().setSp(12),
                     color: Colors.black,
                   ),
                   decoration: InputDecoration(
                     hintText: 'Write a comment...',
                     hintStyle: TextStyle(
                       fontSize: ScreenUtil().setSp(12),
                       color: Colors.grey,
                     ),
                     filled: true,
                     fillColor: Colors.grey[200],
                     contentPadding: EdgeInsets.symmetric(
                       horizontal: ScreenUtil().setWidth(12),
                       vertical: ScreenUtil().setHeight(10),
                     ),
                     border: OutlineInputBorder(
                       borderRadius: BorderRadius.circular(20),
                       borderSide: BorderSide.none,
                     ),
                     suffixIcon: IconButton(
                       tooltip: 'Send comment',
                       icon: const Icon(
                         Icons.send,
                         color: Colors.blue,
                       ),
                       onPressed: _submitComment,
                     ),
                   ),
                   // Keep the input focused after keyboard submission.
                   onEditingComplete: () {},
                   onSubmitted: (_) => _submitComment(),
                 ),
               ),
             ],
           ),
           SizedBox(
             height: ScreenUtil().setHeight(5),
           ),
           // Show or hide this post's comments.
           TextButton(
             onPressed: () {
               setState(() {
                 _showComments = !_showComments;
               });
             },
             child: Text(
               _showComments
                   ? 'Hide comments (${_comments.length})'
                   : 'View comments (${_comments.length})',
               style: TextStyle(
                 fontSize: ScreenUtil().setSp(12),
                 fontWeight: FontWeight.bold,
                 color: Colors.black,
               ),
             ),
           ),
           if (_showComments && _comments.isEmpty)
             Padding(
               padding: EdgeInsets.all(
                 ScreenUtil().setSp(8),
               ),
               child: const Text(
                 'No comments yet.',
                 style: TextStyle(color: Colors.grey),
               ),
             ),
           if (_showComments)
             ..._comments.map(
               (comment) => ListTile(
                 contentPadding: EdgeInsets.zero,
                 leading: const ProfileAvatar(radius: 14),
                 title: const Text(
                   'You',
                   style: TextStyle(
                     fontWeight: FontWeight.bold,
                     fontSize: 13,
                   ),
                 ),
                 subtitle: Text(
                   comment,
                   style: const TextStyle(
                     color: Colors.black87,
                     fontSize: 13,
                   ),
                 ),
               ),
             ),
         ],
       ),
     ),
   );
 }
}