import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';


class Homescreen  extends StatelessWidget{

   Homescreen({super.key});

  final List<Map<String, String>> stories = [
    {'name': 'Yours story', 'image': 'assets/images/story.jpeg'},
    {'name': 'Hanan', 'image': 'assets/images/profile.jpeg'},
    {'name': 'Imran', 'image': 'assets/images/profile1.jpg'},
    {'name': 'Usman', 'image': 'assets/images/profile2.jpeg'},
    {'name': 'Ali', 'image': 'assets/images/profile3.jpeg'},
    {'name': 'Zohan', 'image': 'assets/images/profile.jpeg'},
  ];

  final List<Map<dynamic, dynamic>> posts = [
    {
      'name': 'Hanan',
      'image': 'assets/images/post.jpeg',
      'profile':'assets/images/profile.jpeg',
      'time': '1h ago',
      'likes':'2000',
      'caption': 'Enjoying the day ✨',
    },
    {
      'name': 'Imran',
      'profile':'assets/images/profile1.jpg',
      'image': 'assets/images/post1.jpeg',
      'time': '2h ago',
      'likes':'1000',
      'caption': 'Life is beautiful 🌸',
    },
    {
      'name': 'Usman',
      'profile':'assets/images/profile2.jpeg',
      'image': 'assets/images/post2.jpeg',
      'time': '3h ago',
      'likes':'2500',
      'caption': 'Stay positive 💪',
    },
    {
      'name': 'Ali',
      'profile':'assets/images/profile3.jpeg',
      'image': 'assets/images/post3.jpeg',
      'time': '4h ago',
      'likes':'4500',
      'caption': 'Weekend vibes 😎',
    },
    {
      'name': 'Zohan',
      'profile':'assets/images/profile.jpeg',
      'image': 'assets/images/post4.jpeg',
      'time': '5h ago',
      'likes':'4200',
      'caption': 'Chilling out 🍃',
    },
    {
      'name': 'Ahsan',
      'profile':'assets/images/profile.jpeg',
      'image': 'assets/images/post5.jpeg',
      'time': '6h ago',
      'likes':'2870',
      'caption': 'Work hard, dream big 🚀',
    },
    {
      'name': 'Hamza',
      'profile':'assets/images/profile.jpeg',
      'image': 'assets/images/post.jpeg',
      'time': '7h ago',
      'likes':'13200',
      'caption': 'Keep smiling 😊',
    },
    {
      'name': 'Saad',
      'profile':'assets/images/profile.jpeg',
      'image': 'assets/images/post.jpeg',
      'time': '8h ago',
      'likes':'19000',
      'caption': 'Moments matter ❤️',
    },
    {
      'name': 'Bilal',
      'profile':'assets/images/profile.jpeg',
      'image': 'assets/images/post.jpeg',
      'time': '9h ago',
      'likes':'2000',
      'caption': 'Good vibes only ✌️',
    },
    {
      'name': 'Faizan',
      'profile':'assets/images/profile.jpeg',
      'image': 'assets/images/post.jpeg',
      'time': '10h ago',
      'likes':'2000',
      'caption': 'Just another day 🌍',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          elevation: 0.6,
          shadowColor: Colors.black12,
          title: Text(
            'instagram',
            style: TextStyle(
              fontSize: 34,
              color: Colors.black,
              fontFamily: 'insta',
              fontWeight: FontWeight.bold
            ),
          ),
          actions: [
            Row(
              children: [
                Icon(FontAwesomeIcons.heart),
                SizedBox(width: 12),
                Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: Icon(FontAwesomeIcons.facebookMessenger),
                ),
                SizedBox(width: 8),
              ],
            ),
          ],
        ),
        body: Container(
          child: Column(
            children: [
              SizedBox(
                height: 100,
                child: ListView.builder(
                  itemCount: stories.length,
                  scrollDirection: Axis.horizontal,
                  physics: BouncingScrollPhysics(),
                  itemBuilder: (context, Index) {
                    final story = stories[Index];
                    return Padding(
                      padding: EdgeInsets.only(right: 8, left: 2),
                      child: Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(35),
                            child: Image.asset( story['image'].toString(),
                              
                              height: 70,
                              width: 70,
                            ),
                          ),
                          Text(story['name'].toString()),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: posts.length,
                  physics: BouncingScrollPhysics(),
                  itemBuilder: (context, Index) {
                    final post = posts[Index];
                    return Card(
                      elevation: 10,
                      margin: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ListTile(
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(30),
                              child: Image.asset(post['profile'].toString(),
                                
                                height: 50,
                                width: 50,
                                fit: BoxFit.cover,
                              ),
                            ),
                            title: Text(post['name'].toString(),style: TextStyle(fontWeight: FontWeight.bold),),
                            subtitle: Text(post['time'].toString()),
                            trailing: Icon(FontAwesomeIcons.ellipsisVertical),
                          ),
                          ClipRRect(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(1),
                              bottom: Radius.circular(20),
                            ),
                            child: Image.asset(
                              post['image'].toString(),
                              height: 300,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.favorite,
                                  color: int.parse(post['likes']) > 1000
                                      ? Colors.red
                                      : Colors.grey,
                                ),
                                SizedBox(width: 9),
                                Icon(FontAwesomeIcons.comment),
                                SizedBox(width: 9),
                                Icon(FontAwesomeIcons.shareFromSquare),
                                Spacer(),
                                Icon(Icons.bookmark_border_sharp),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 6),
                            child: Text('${post['likes']} Likes',style: TextStyle(fontWeight: FontWeight.bold),),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text('@${post['name']} - ${post['caption']} ',style: TextStyle(fontWeight: FontWeight.bold),),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Container(
                margin: EdgeInsets.all(10),
                padding: EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 8,
                      spreadRadius: 2,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(Icons.home_filled, size: 30),
                    SizedBox(width: 35),
                    Icon(FontAwesomeIcons.search, size: 22),
                    SizedBox(width: 59),
                    Icon(FontAwesomeIcons.squarePlus),
                    SizedBox(width: 60),
                    Icon(Icons.video_collection_outlined, size: 22),
                    SizedBox(width: 70),
                    Icon(Icons.person_2_outlined, size: 23),
                  ],
                ),
              ),
            ],
          ),
        ),
    );
  }}
