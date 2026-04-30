import 'package:love/product_page.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

ImageProvider? safeImage(dynamic url) {
  if (url == null) return null;
  if (url.toString().isEmpty) return null;
  return NetworkImage(url);
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Love Net Chat',
      theme: ThemeData(primarySwatch: Colors.pink),
      home: WelcomePage(),
    );
  }
}

// ================= MODEL =================
class Girl {
  final String name;
  final int age;
  final String image;
  final String phone;
  final String distance;

  Girl({
    required this.name,
    required this.age,
    required this.image,
    required this.phone,
    required this.distance,
  });
}

// ================= SAMPLE DATA =================
List<Girl> girls = [
  Girl(
      name: "Amira",
      age: 24,
      image: "assets/g1.jpg",
      phone: "255712345678",
      distance: "50 m"),
  Girl(
      name: "Sarah",
      age: 22,
      image: "assets/g2.jpg",
      phone: "255712345678",
      distance: "100 m"),
  Girl(
      name: "Lily",
      age: 23,
      image: "assets/g3.jpg",
      phone: "255712345678",
      distance: "300 m"),
];

// ================= WELCOME PAGE =================
class WelcomePage extends StatelessWidget {
  final List<String> sliderImages = [
    "assets/g1.jpg",
    "assets/g2.jpg",
    "assets/g3.jpg",
  ];

  final List<String> previewImages = [
    "assets/g1.jpg",
    "assets/g2.jpg",
    "assets/g3.jpg",
    "assets/g1.jpg",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 🔥 TOP SLIDER SECTION
            Stack(
              children: [
                CarouselSlider(
                  options: CarouselOptions(
                    height: 300,
                    autoPlay: true,
                    viewportFraction: 1,
                  ),
                  items: sliderImages.map((img) {
                    return Image.asset(
                      img,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    );
                  }).toList(),
                ),
                Container(
                  height: 300,
                  color: Colors.black.withOpacity(0.4),
                ),
                Positioned.fill(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.favorite, color: Colors.white, size: 60),
                      Text(
                        "LOVE NET CHAT",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Meet people near you instantly 💕",
                        style: TextStyle(color: Colors.white70),
                      ),
                      SizedBox(height: 20),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pink,
                          padding: EdgeInsets.symmetric(
                              horizontal: 40, vertical: 15),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => LoginPage()),
                          );
                        },
                        child: Text("Get Started"),
                      )
                    ],
                  ),
                )
              ],
            ),

            SizedBox(height: 20),

            // 🔥 FEATURES SECTION
            Padding(
              padding: EdgeInsets.all(15),
              child: Column(
                children: [
                  Text(
                    "Why Choose Us 💕",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _feature(Icons.location_on, "Nearby"),
                      _feature(Icons.chat, "Instant Chat"),
                      _feature(Icons.verified, "Verified"),
                    ],
                  )
                ],
              ),
            ),

            SizedBox(height: 20),

            // 🔥 GRID PREVIEW (LIKE REAL APP)
            Padding(
              padding: EdgeInsets.all(10),
              child: Column(
                children: [
                  Text(
                    "Popular Nearby 💕",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: previewImages.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.8,
                    ),
                    itemBuilder: (context, index) {
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.asset(
                            previewImages[index],
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            // 🔥 BOTTOM CTA
            Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(
                    "Join Now & Start Chatting 💬",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pink,
                      padding:
                          EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => LoginPage()),
                      );
                    },
                    child: Text("Create Account"),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _feature(IconData icon, String title) {
    return Column(
      children: [
        Icon(icon, color: Colors.pink, size: 30),
        SizedBox(height: 5),
        Text(title),
      ],
    );
  }
}

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool isLogin = true;
  bool isLoading = false;
  bool showPassword = false;

  final emailController = TextEditingController();
  final passController = TextEditingController();
  final nameController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  // ================= ADMIN CREDENTIALS =================
  final String adminEmail = "admin@love.com";
  final String adminPassword = "123456";

  Future<void> handleAuth() async {
    String email = emailController.text.trim();
    String password = passController.text.trim();
    String name = nameController.text.trim();

    // ================= ADMIN LOGIN FIRST =================
    if (email.toLowerCase() == adminEmail && password == adminPassword) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => AdminDashboard()),
      );
      return;
    }

    // ================= NORMAL VALIDATION =================
    if (email.isEmpty || password.isEmpty || (!isLogin && name.isEmpty)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      UserCredential userCred;

      if (isLogin) {
        userCred = await FirebaseAuth.instance
            .signInWithEmailAndPassword(email: email, password: password);
      } else {
        userCred = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(email: email, password: password);

        await FirebaseFirestore.instance
            .collection('users')
            .doc(userCred.user!.uid)
            .set({
          'name': name,
          'email': email,
          'image': '',
          'createdAt': FieldValue.serverTimestamp(),
        });
      }

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ProfilePage(user: userCred.user!),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      body: Center(
        child: SingleChildScrollView(
          child: Card(
            margin: EdgeInsets.all(20),
            elevation: 10,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.favorite, color: Colors.pink, size: 60),
                    SizedBox(height: 10),
                    Text(
                      isLogin ? "Login" : "Create Account",
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 20),

                    // ================= NAME =================
                    if (!isLogin)
                      TextFormField(
                        controller: nameController,
                        decoration: InputDecoration(
                          labelText: "Name",
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (!isLogin && (value == null || value.isEmpty)) {
                            return "Enter your name";
                          }
                          return null;
                        },
                      ),

                    if (!isLogin) SizedBox(height: 10),

                    // ================= EMAIL =================
                    TextFormField(
                      controller: emailController,
                      decoration: InputDecoration(
                        labelText: "Email",
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) =>
                          value!.isEmpty ? "Enter email" : null,
                    ),

                    SizedBox(height: 10),

                    // ================= PASSWORD =================
                    TextFormField(
                      controller: passController,
                      obscureText: !showPassword,
                      decoration: InputDecoration(
                        labelText: "Password",
                        border: OutlineInputBorder(),
                        suffixIcon: IconButton(
                          icon: Icon(showPassword
                              ? Icons.visibility
                              : Icons.visibility_off),
                          onPressed: () {
                            setState(() {
                              showPassword = !showPassword;
                            });
                          },
                        ),
                      ),
                      validator: (value) =>
                          value!.isEmpty ? "Enter password" : null,
                    ),

                    SizedBox(height: 20),

                    // ================= BUTTON =================
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pink,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: isLoading ? null : handleAuth,
                        child: isLoading
                            ? CircularProgressIndicator(color: Colors.white)
                            : Text(
                                isLogin ? "Login" : "Register",
                                style: TextStyle(fontSize: 16),
                              ),
                      ),
                    ),

                    SizedBox(height: 10),

                    // ================= SWITCH =================
                    TextButton(
                      onPressed: () {
                        setState(() {
                          isLogin = !isLogin;
                        });
                      },
                      child: Text(
                        isLogin
                            ? "Don't have an account? Create one"
                            : "Already have account? Login",
                      ),
                    ),

                    SizedBox(height: 10),

                    // ================= ADMIN INFO =================
                    Text(
                      "Admin: admin@love.com / 123456",
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ================= HOME =================
class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  TextEditingController searchController = TextEditingController();
  List<Girl> filteredGirls = girls;

  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  // ================= SAFE IMAGE =================
  ImageProvider? safeImage(dynamic url) {
    if (url == null) return null;
    if (url.toString().isEmpty) return null;
    return NetworkImage(url);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Love Net 💕"),
        bottom: TabBar(
          controller: tabController,
          tabs: [
            Tab(icon: Icon(Icons.home), text: "Feed"),
            Tab(icon: Icon(Icons.people), text: "Nearby"),
          ],
        ),
      ),
      body: TabBarView(
        controller: tabController,
        children: [
          buildFeed(),
          buildNearby(),
        ],
      ),
    );
  }

  // ================= FEED =================
  Widget buildFeed() {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('posts').snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(
              child:
                  Center(child: CircularProgressIndicator(color: Colors.pink)));
        }

        if (!snapshot.hasData) {
          return Center(child: Text("No posts found"));
        }

        final posts = snapshot.data!.docs;

        if (posts.isEmpty) {
          return Center(child: Text("No posts yet"));
        }

        return ListView.builder(
          itemCount: posts.length,
          itemBuilder: (context, index) {
            var post = posts[index];

            return Card(
              margin: EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ================= USER INFO =================
                  FutureBuilder<DocumentSnapshot>(
                    future: FirebaseFirestore.instance
                        .collection('users')
                        .doc(post['userId'])
                        .get(),
                    builder: (context, snap) {
                      if (!snap.hasData) {
                        return ListTile(title: Text("Loading..."));
                      }

                      var user = snap.data!.data() as Map<String, dynamic>?;

                      if (user == null) {
                        return ListTile(title: Text("Unknown User"));
                      }

                      return ListTile(
                        leading: CircleAvatar(
                          backgroundImage: safeImage(user['image']),
                          child: safeImage(user['image']) == null
                              ? Icon(Icons.person)
                              : null,
                        ),
                        title: Text(user['name'] ?? "User"),
                      );
                    },
                  ),

                  // ================= POST CONTENT =================
                  if (post['type'] == 'image' &&
                      post['url'] != null &&
                      post['url'].toString().isNotEmpty)
                    Image.network(post['url']),

                  if (post['type'] == 'video')
                    Container(
                      height: 200,
                      color: Colors.black,
                      child: Center(
                        child: Icon(Icons.play_arrow,
                            color: Colors.white, size: 50),
                      ),
                    ),

                  // ================= CAPTION =================
                  Padding(
                    padding: EdgeInsets.all(10),
                    child: Text(post['caption'] ?? ""),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // ================= NEARBY =================
  Widget buildNearby() {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            children: [
              Text("Find Nearby Matches 💕",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text("Connect with people near your location",
                  style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),

        // SEARCH
        Padding(
          padding: EdgeInsets.all(10),
          child: TextField(
            controller: searchController,
            decoration: InputDecoration(
              hintText: "Search...",
              prefixIcon: Icon(Icons.search),
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
            ),
            onChanged: (value) {
              setState(() {
                filteredGirls = girls
                    .where((g) =>
                        g.name.toLowerCase().contains(value.toLowerCase()))
                    .toList();
              });
            },
          ),
        ),

        // GRID
        Expanded(
          child: GridView.builder(
            padding: EdgeInsets.all(10),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.75,
            ),
            itemCount: filteredGirls.length,
            itemBuilder: (context, index) {
              final girl = filteredGirls[index];

              return Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)),
                elevation: 4,
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(15)),
                      child: Image.asset(
                        girl.image,
                        height: 120,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text("${girl.name}, ${girl.age}",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    Text("📍 ${girl.distance}",
                        style: TextStyle(color: Colors.grey)),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => DetailPage(girl: girl)),
                        );
                      },
                      child: Text("Chat"),
                    )
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ================= DETAIL =================
class DetailPage extends StatelessWidget {
  final Girl girl;

  DetailPage({required this.girl});

  void openWhatsApp(String phone) async {
    final url = Uri.parse("https://wa.me/$phone");
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(girl.name)),
      body: Column(
        children: [
          Image.asset(girl.image, height: 250, fit: BoxFit.cover),
          SizedBox(height: 10),
          Text("${girl.name}, ${girl.age}",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            onPressed: () => openWhatsApp(girl.phone),
            child: Text("Chat on WhatsApp"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => PaymentPage()),
              );
            },
            child: Text("Make Payment"),
          ),
        ],
      ),
    );
  }
}

class ChatPage extends StatefulWidget {
  final String userName;

  ChatPage({required this.userName});

  @override
  _ChatPageState createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController msgController = TextEditingController();
  List<String> messages = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Chat with ${widget.userName}")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return Container(
                  alignment: Alignment.centerRight,
                  padding: EdgeInsets.all(8),
                  child: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.pink.shade100,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(messages[index]),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.all(10),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: msgController,
                    decoration: InputDecoration(
                      hintText: "Type message...",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send, color: Colors.pink),
                  onPressed: () {
                    if (msgController.text.isNotEmpty) {
                      setState(() {
                        messages.add(msgController.text);
                      });
                      msgController.clear();
                    }
                  },
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

class ProfilePage extends StatefulWidget {
  final User user;

  ProfilePage({required this.user});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final nameController = TextEditingController();
  final captionController = TextEditingController();

  File? profileImage;
  File? postImage;
  File? videoFile;

  // ================= FIREBASE STORAGE =================
  Future<String> uploadFile(File file, String folder) async {
    String fileName = "$folder/${DateTime.now().millisecondsSinceEpoch}.jpg";

    UploadTask task = FirebaseStorage.instance.ref(fileName).putFile(file);

    TaskSnapshot snap = await task;
    return await snap.ref.getDownloadURL();
  }

  @override
  void initState() {
    super.initState();

    FirebaseFirestore.instance
        .collection('users')
        .doc(widget.user.uid)
        .get()
        .then((doc) {
      if (doc.exists) {
        setState(() {
          nameController.text = doc['name'] ?? "";
        });
      }
    });
  }

  // ================= PROFILE IMAGE =================
  Future<void> pickProfileImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);

    if (picked == null) return;

    setState(() {
      profileImage = File(picked.path);
    });

    String url = await uploadFile(profileImage!, "profiles");

    await FirebaseFirestore.instance
        .collection('users')
        .doc(widget.user.uid)
        .update({'image': url});
  }

  // ================= PICK POST IMAGE =================
  Future<void> pickPostImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);

    if (picked == null) return;

    setState(() {
      postImage = File(picked.path);
    });
  }

  // ================= PICK VIDEO =================
  Future<void> pickVideo() async {
    final picked = await ImagePicker().pickVideo(source: ImageSource.gallery);

    if (picked == null) return;

    setState(() {
      videoFile = File(picked.path);
    });
  }

  // ================= UPLOAD POST =================
  Future<void> uploadPost() async {
    String id = DateTime.now().millisecondsSinceEpoch.toString();

    if (postImage == null && videoFile == null) return;

    if (postImage != null) {
      String url = await uploadFile(postImage!, "posts");

      await FirebaseFirestore.instance.collection('posts').doc(id).set({
        'userId': widget.user.uid,
        'type': 'image',
        'url': url,
        'caption': captionController.text,
        'createdAt': FieldValue.serverTimestamp(),
      });
    }

    if (videoFile != null) {
      String url = await uploadFile(videoFile!, "videos");

      await FirebaseFirestore.instance.collection('posts').doc(id).set({
        'userId': widget.user.uid,
        'type': 'video',
        'url': url,
        'caption': captionController.text,
        'createdAt': FieldValue.serverTimestamp(),
      });
    }

    setState(() {
      postImage = null;
      videoFile = null;
      captionController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Profile")),
      body: SingleChildScrollView(
        child: StreamBuilder<DocumentSnapshot>(
          stream: FirebaseFirestore.instance
              .collection('users')
              .doc(widget.user.uid)
              .snapshots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                  child: CircularProgressIndicator(color: Colors.pink));
            }

            if (!snapshot.hasData || snapshot.data == null) {
              return Center(child: Text("No profile data"));
            }

            final data = snapshot.data!.data() as Map<String, dynamic>? ?? {};

            return Column(
              children: [
                GestureDetector(
                  onTap: pickProfileImage,
                  child: CircleAvatar(
                    radius: 50,
                    backgroundImage: (data['image'] != null &&
                            data['image'].toString().isNotEmpty)
                        ? NetworkImage(data['image'])
                        : null,
                    child: (data['image'] == null ||
                            data['image'].toString().isEmpty)
                        ? Icon(Icons.person, size: 50)
                        : null,
                  ),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(labelText: "Name"),
                ),
                ElevatedButton(
                  onPressed: () async {
                    await FirebaseFirestore.instance
                        .collection('users')
                        .doc(widget.user.uid)
                        .update({
                      'name': nameController.text,
                    });

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Updated")),
                    );
                  },
                  child: Text("Update"),
                ),
                Divider(),
                Text("Create Post"),
                TextField(
                  controller: captionController,
                  decoration: InputDecoration(labelText: "Caption"),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                        onPressed: pickPostImage, child: Text("Image")),
                    ElevatedButton(onPressed: pickVideo, child: Text("Video")),
                    ElevatedButton(onPressed: uploadPost, child: Text("Post")),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

// ================= FIREBASE STORAGE =================
Future<String> uploadFile(File file, String folder) async {
  String fileName = "$folder/${DateTime.now().millisecondsSinceEpoch}.jpg";

  UploadTask task = FirebaseStorage.instance.ref(fileName).putFile(file);

  TaskSnapshot snap = await task;

  return await snap.ref.getDownloadURL();
}

// ================= MAP =================
class MapPage extends StatelessWidget {
  final LatLng center = LatLng(-6.8, 39.28);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Nearby Map")),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(target: center, zoom: 14),
        markers: {
          Marker(
              markerId: MarkerId("1"),
              position: LatLng(-6.800, 39.280),
              infoWindow: InfoWindow(title: "Amira - 50m")),
          Marker(
              markerId: MarkerId("2"),
              position: LatLng(-6.802, 39.282),
              infoWindow: InfoWindow(title: "Sarah - 100m")),
        },
      ),
    );
  }
}

// ================= PAYMENT =================
class PaymentPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Payment Info")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            ListTile(title: Text("M-Pesa"), subtitle: Text("0712345678")),
            ListTile(title: Text("Tigo Pesa"), subtitle: Text("0652345678")),
          ],
        ),
      ),
    );
  }
}

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  Widget _card({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 15),
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [color.withOpacity(0.8), color],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 10,
              offset: Offset(0, 5),
            )
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundColor: Colors.white,
              child: Icon(icon, color: color),
            ),
            SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold)),
                  SizedBox(height: 5),
                  Text(subtitle,
                      style: TextStyle(color: Colors.white70, fontSize: 12)),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: Colors.white, size: 18),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.red.shade700, Colors.pink.shade400],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              SizedBox(height: 20),
              Text(
                "Admin Control Panel 👑",
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
              Text("Manage your Love Net App",
                  style: TextStyle(color: Colors.white70)),
              SizedBox(height: 20),
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(30)),
                  ),
                  child: ListView(
                    children: [
                      _card(
                        icon: Icons.people,
                        title: "Users",
                        subtitle: "View and manage all users",
                        color: Colors.pink,
                        onTap: () {},
                      ),
                      _card(
                        icon: Icons.post_add,
                        title: "Posts",
                        subtitle: "Approve or delete posts",
                        color: Colors.blue,
                        onTap: () {},
                      ),
                      _card(
                        icon: Icons.shopping_bag,
                        title: "Products",
                        subtitle: "Manage system products",
                        color: Colors.green,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => AddProductPage()),
                          );
                        },
                      ),
                      _card(
                        icon: Icons.report,
                        title: "Reports",
                        subtitle: "Check system reports",
                        color: Colors.orange,
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
