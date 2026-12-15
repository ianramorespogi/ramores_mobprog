# Ian Joshua A. Ramores
### INF247
### 2024-1003616

Laboratory 0: Lorem Ipsum

Lab Activity 1: I replaced the bool hasImage in newsfeed_card.dart with an optional String? imagePath. Inside the card I used "if (imagePath != null)" so the Image.asset is only shown when a post has an image; if it is null, nothing is added and no empty space is left. In newsfeed_screen.dart, my post has no imagePath while Roben Juanatas' post has one, so one NewsFeedCard widget handles both cases. I also made a ProfileAvatar widget that shows a profile photo or a default icon, and a PostActions widget that uses setState to update the like count when Like is tapped.


Lab Activity 2: I developed Tambayan, a social-media-style Flutter application featuring a bottom navigation bar 
across Home, Notifications, and Profile screens, populated with 10 feed posts and 20 notification 
entries. I implemented interactive Like toggling and a comment input field backed by Flutter state 
management, reinforcing my understanding of widget composition, multi-screen navigation, and 
responsive UI updates.


Lab Activity 3: I developed a Facebook-style profile screen for Tambayan using reusable widgets such as PostCard, CustomInformation, and CustomButton. I customized the profile name, followers, and following count, and added Posts, About, and Photos tabs using layout widgets and GridView. I also implemented support for local and network images with fallback icons. The main challenges I encountered were undefined widget classes, incorrect imports, and inconsistent file names. I resolved these by updating the class names, correcting the imports, and reusing existing widgets across different screens. This activity improved my understanding of widget reusability, layout management, and code organization.


Lab Activity 4: I implemented an interactive DetailScreen in Tambayan by making posts and notifications clickable using Navigator.push() and MaterialPageRoute. I learned that named routes use predefined route names, while MaterialPageRoute allows direct navigation and passing of data through constructors. I also learned that unnamed constructors use the class name, while named constructors provide alternative ways to initialize objects. I used named parameters to pass post details, images, and likes between screens. Additionally, I implemented an interactive Like button using setState() and added fallback profile icons for notifications without images. I encountered errors involving imports and widget integration, which I addressed by correcting the code and restoring the necessary classes. This activity improved my understanding of navigation, constructors, state management, and widget reusability.