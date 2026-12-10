import 'package:flutter/material.dart';
class ProfileScreen extends StatefulWidget {
 const ProfileScreen({super.key});
 @override
 State<ProfileScreen> createState() => _ProfileScreenState();
}
class _ProfileScreenState extends State<ProfileScreen>
   with AutomaticKeepAliveClientMixin {
 final _formKey = GlobalKey<FormState>();
 final _nameController = TextEditingController();
 final _bioController = TextEditingController();
 String _name = '';
 String _bio = '';
 bool _isEditing = false;
 @override
 bool get wantKeepAlive => true;
 void _editProfile() {
   _nameController.text = _name;
   _bioController.text = _bio;
   setState(() {
     _isEditing = true;
   });
 }
 void _saveProfile() {
   if (!(_formKey.currentState?.validate() ?? false)) {
     return;
   }
   FocusScope.of(context).unfocus();
   setState(() {
     _name = _nameController.text.trim();
     _bio = _bioController.text.trim();
     _isEditing = false;
   });
 }
 void _cancelEditing() {
   FocusScope.of(context).unfocus();
   setState(() {
     _isEditing = false;
   });
 }
 @override
 void dispose() {
   _nameController.dispose();
   _bioController.dispose();
   super.dispose();
 }
 @override
 Widget build(BuildContext context) {
   super.build(context);
   return ListView(
     padding: const EdgeInsets.all(16),
     children: [
       // Decorative profile cover.
       Container(
         height: 130,
         decoration: BoxDecoration(
           borderRadius: BorderRadius.circular(16),
           gradient: const LinearGradient(
             colors: [
               Color(0xFF0CD7F1),
               Color(0xFF007F91),
             ],
             begin: Alignment.topLeft,
             end: Alignment.bottomRight,
           ),
         ),
         alignment: Alignment.center,
         child: const Text(
           'My Tambayan Profile',
           style: TextStyle(
             color: Colors.white,
             fontSize: 22,
             fontWeight: FontWeight.bold,
           ),
         ),
       ),
       const SizedBox(height: 20),
       const Center(
         child: CircleAvatar(
           radius: 44,
           backgroundColor: Color(0xFFE0F7FA),
           child: Icon(
             Icons.person,
             size: 54,
             color: Color(0xFF007F91),
           ),
         ),
       ),
       const SizedBox(height: 12),
       Text(
         _name.isEmpty ? 'Your name' : _name,
         textAlign: TextAlign.center,
         style: const TextStyle(
           fontSize: 24,
           fontWeight: FontWeight.bold,
         ),
       ),
       const SizedBox(height: 8),
       Text(
         _bio.isEmpty ? 'Add a short bio about yourself.' : _bio,
         textAlign: TextAlign.center,
         style: const TextStyle(
           fontSize: 15,
           color: Colors.black54,
         ),
       ),
       const SizedBox(height: 20),
       if (!_isEditing)
         ElevatedButton.icon(
           onPressed: _editProfile,
           icon: const Icon(Icons.edit_outlined),
           label: const Text('Edit Profile'),
         ),
       if (_isEditing)
         Card(
           child: Padding(
             padding: const EdgeInsets.all(16),
             child: Form(
               key: _formKey,
               child: Column(
                 crossAxisAlignment: CrossAxisAlignment.stretch,
                 children: [
                   const Text(
                     'Edit Profile',
                     style: TextStyle(
                       fontSize: 20,
                       fontWeight: FontWeight.bold,
                     ),
                   ),
                   const SizedBox(height: 16),
                   TextFormField(
                     controller: _nameController,
                     textCapitalization: TextCapitalization.words,
                     textInputAction: TextInputAction.next,
                     maxLength: 60,
                     decoration: const InputDecoration(
                       labelText: 'Display name',
                       prefixIcon: Icon(Icons.person_outline),
                       border: OutlineInputBorder(),
                     ),
                     validator: (value) {
                       if (value == null || value.trim().isEmpty) {
                         return 'Please enter your name.';
                       }
                       return null;
                     },
                   ),
                   const SizedBox(height: 12),
                   TextFormField(
                     controller: _bioController,
                     textCapitalization:
                         TextCapitalization.sentences,
                     minLines: 3,
                     maxLines: 5,
                     maxLength: 250,
                     decoration: const InputDecoration(
                       labelText: 'Bio',
                       hintText: 'Tell us about yourself',
                       alignLabelWithHint: true,
                       border: OutlineInputBorder(),
                     ),
                   ),
                   const SizedBox(height: 16),
                   Row(
                     children: [
                       Expanded(
                         child: OutlinedButton(
                           onPressed: _cancelEditing,
                           child: const Text('Cancel'),
                         ),
                       ),
                       const SizedBox(width: 12),
                       Expanded(
                         child: ElevatedButton(
                           onPressed: _saveProfile,
                           child: const Text('Save'),
                         ),
                       ),
                     ],
                   ),
                 ],
               ),
             ),
           ),
         ),
     ],
   );
 }
}