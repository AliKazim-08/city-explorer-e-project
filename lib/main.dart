import 'package:flutter/material.dart';
import 'search_page.dart';
import 'settings_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'City Explorer',
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  final Map<String, List<Map<String, dynamic>>> locations = {
    "Karachi": [
      {"name": "Clifton Beach", "details": "Famous beach for evening walks, camel rides, and sunset views.", "rating": 0.0, "reviews": []},
      {"name": "Mazar-e-Quaid", "details": "Tomb of Muhammad Ali Jinnah surrounded by gardens.", "rating": 0.0, "reviews": []},
      {"name": "Frere Hall", "details": "Historic building with gardens, exhibitions, and cultural events.", "rating": 0.0, "reviews": []},
      {"name": "Pakistan Maritime Museum", "details": "Museum with naval history, submarines, and ships.", "rating": 0.0, "reviews": []},
      {"name": "Karachi Zoo", "details": "Popular zoo with various animals and family-friendly environment.", "rating": 0.0, "reviews": []},
    ],
    "Islamabad": [
      {"name": "Faisal Mosque", "details": "Largest mosque in Pakistan located at the foothills of Margalla Hills.", "rating": 0.0, "reviews": []},
      {"name": "Daman-e-Koh", "details": "Hilltop viewpoint offering panoramic views of Islamabad.", "rating": 0.0, "reviews": []},
      {"name": "Rawal Lake", "details": "Beautiful lake with boating and picnic spots.", "rating": 0.0, "reviews": []},
      {"name": "Pakistan Monument", "details": "National monument with museum and gardens representing Pakistani culture.", "rating": 0.0, "reviews": []},
      {"name": "Saidpur Village", "details": "Historic village turned tourist spot with restaurants and culture.", "rating": 0.0, "reviews": []},
    ],
    "Lahore": [
      {"name": "Badshahi Mosque", "details": "Historic mosque from Mughal era, grand architecture.", "rating": 0.0, "reviews": []},
      {"name": "Lahore Fort", "details": "Ancient fort with museums, gardens, and Mughal history.", "rating": 0.0, "reviews": []},
      {"name": "Shalimar Gardens", "details": "Beautiful Mughal gardens with fountains and terraces.", "rating": 0.0, "reviews": []},
      {"name": "Minar-e-Pakistan", "details": "Iconic national monument representing Pakistan's independence.", "rating": 0.0, "reviews": []},
      {"name": "Lahore Museum", "details": "Museum showcasing art, history, and cultural heritage of Lahore.", "rating": 0.0, "reviews": []},
    ],
    "Peshawar": [
      {"name": "Bala Hisar Fort", "details": "Historic fort with panoramic city views.", "rating": 0.0, "reviews": []},
      {"name": "Khyber Pass", "details": "Famous mountain pass connecting Pakistan and Afghanistan.", "rating": 0.0, "reviews": []},
      {"name": "Peshawar Museum", "details": "Museum with Gandhara art and cultural history.", "rating": 0.0, "reviews": []},
      {"name": "Qissa Khwani Bazaar", "details": "Historic market with food, souvenirs, and culture.", "rating": 0.0, "reviews": []},
      {"name": "Islamia College", "details": "Historic educational institution with beautiful architecture.", "rating": 0.0, "reviews": []},
    ],
    "Khyber Pakhtunkhwa": [
      {"name": "Swat Valley", "details": "Scenic valley with rivers, mountains, and tourism spots.", "rating": 0.0, "reviews": []},
      {"name": "Malam Jabba", "details": "Popular ski resort and hill station in KP.", "rating": 0.0, "reviews": []},
      {"name": "Kalam Valley", "details": "Beautiful valley with rivers, lakes, and forests.", "rating": 0.0, "reviews": []},
      {"name": "Ramsar Lake", "details": "Picturesque lake in the mountains.", "rating": 0.0, "reviews": []},
      {"name": "Dir", "details": "Historic town with scenic beauty and culture.", "rating": 0.0, "reviews": []},
    ],
  };


  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      buildHomePage(),
      SearchPage(locations: locations, onSelectPage: _onItemTapped),
      SettingsPage(onSelectPage: _onItemTapped),
    ];
  }

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return _pages[_selectedIndex];
  }

  Widget buildHomePage() {
    return Scaffold(
      appBar: AppBar(
        title: const Text("City Explorer", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      drawer: buildDrawer(),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: locations.entries.expand((entry) {
          final city = entry.key;
          final locs = entry.value;
          return [
            Text(city, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ...locs.map((loc) => Card(
              margin: const EdgeInsets.symmetric(vertical: 6),
              elevation: 3,
              child: ListTile(
                title: Text(loc["name"]),
                subtitle: Text(loc["details"]),
                trailing: RatingStars(loc: loc),
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => LocationDetailPage(loc: loc)));
                },
              ),
            )),
            const SizedBox(height: 16),
          ];
        }).toList(),
      ),
      bottomNavigationBar: buildBottomNav(),
    );
  }

  Drawer buildDrawer() {
    return Drawer(
      child: Column(
        children: [
          const UserAccountsDrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            accountName: Text('Ali'),
            accountEmail: Text('Ali@gmail.com'),
            currentAccountPicture: CircleAvatar(),
          ),
          ListTile(
            title: const Text('Home'),
            leading: const Icon(Icons.home),
            onTap: () {
              _onItemTapped(0);
              Navigator.pop(context);
            },
          ),
          ListTile(
            title: const Text('Search'),
            leading: const Icon(Icons.search),
            onTap: () {
              _onItemTapped(1);
              Navigator.pop(context);
            },
          ),
          ListTile(
            title: const Text('Settings'),
            leading: const Icon(Icons.settings),
            onTap: () {
              _onItemTapped(2);
              Navigator.pop(context);
            },
          ),
          const Spacer(),
          ListTile(
            title: const Text('Logout'),
            leading: const Icon(Icons.logout),
            onTap: () {},
          ),
        ],
      ),
    );
  }

  BottomNavigationBar buildBottomNav() {
    return BottomNavigationBar(
      backgroundColor: Colors.blue,
      currentIndex: _selectedIndex,
      onTap: _onItemTapped,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home, color: Colors.white), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.search, color: Colors.white), label: 'Search'),
        BottomNavigationBarItem(icon: Icon(Icons.settings, color: Colors.white), label: 'Settings'),
      ],
    );
  }
}

// Rating Stars widget
class RatingStars extends StatefulWidget {
  final Map<String, dynamic> loc;
  const RatingStars({super.key, required this.loc});

  @override
  State<RatingStars> createState() => _RatingStarsState();
}

class _RatingStarsState extends State<RatingStars> {
  double currentRating = 0.0;

  @override
  void initState() {
    super.initState();
    currentRating = widget.loc["rating"];
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        return IconButton(
          icon: Icon(index < currentRating ? Icons.star : Icons.star_border,
              color: Colors.orange, size: 20),
          onPressed: () {
            setState(() {
              currentRating = index + 1.0;
              widget.loc["rating"] = currentRating;
            });
          },
        );
      }),
    );
  }
}

// Location Detail Page
class LocationDetailPage extends StatefulWidget {
  final Map<String, dynamic> loc;
  const LocationDetailPage({super.key, required this.loc});

  @override
  State<LocationDetailPage> createState() => _LocationDetailPageState();
}

class _LocationDetailPageState extends State<LocationDetailPage> {
  final TextEditingController reviewController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.loc["name"], style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(widget.loc["name"], style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text(widget.loc["details"], style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 20),
          const Text("Rate this location:", style: TextStyle(fontSize: 16)),
          RatingStars(loc: widget.loc),
          const SizedBox(height: 20),
          const Text("Write a Review:", style: TextStyle(fontSize: 16)),
          const SizedBox(height: 6),
          TextField(
            controller: reviewController,
            decoration: InputDecoration(
              hintText: "Enter your review",
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              suffixIcon: IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () {
                    if (reviewController.text.isNotEmpty) {
                      setState(() {
                        widget.loc["reviews"].add(reviewController.text);
                        reviewController.clear();
                      });
                    }
                  }),
            ),
          ),
          const SizedBox(height: 20),
          const Text("Reviews:", style: TextStyle(fontSize: 18)),
          const SizedBox(height: 8),
          Expanded(
            child: widget.loc["reviews"].isEmpty
                ? const Text("No reviews yet")
                : ListView.builder(
              itemCount: widget.loc["reviews"].length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(widget.loc["reviews"][index]),
                  ),
                );
              },
            ),
          ),
        ]),
      ),
    );
  }
}
