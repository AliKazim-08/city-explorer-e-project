import 'package:flutter/material.dart';
import 'main.dart';

class SearchPage extends StatefulWidget {
  final Map<String, List<Map<String, dynamic>>> locations;
  final Function(int) onSelectPage;

  const SearchPage({super.key, required this.locations, required this.onSelectPage});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  String query = "";
  List<Map<String, dynamic>> searchResults = [];

  void updateSearch(String val) {
    query = val.toLowerCase();
    searchResults = [];
    widget.locations.forEach((city, locs) {
      for (var loc in locs) {
        if (loc["name"].toLowerCase().contains(query) ||
            loc["details"].toLowerCase().contains(query) ||
            city.toLowerCase().contains(query)) {
          searchResults.add({...loc, "city": city});
        }
      }
    });
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Search Locations", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      drawer: buildDrawer(context),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              onChanged: updateSearch,
              decoration: const InputDecoration(
                hintText: "Search by name, city, or details",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: searchResults.isEmpty
                  ? const Center(child: Text("No results found"))
                  : ListView.builder(
                itemCount: searchResults.length,
                itemBuilder: (context, index) {
                  final loc = searchResults[index];
                  return Card(
                    elevation: 3,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: ListTile(
                      title: Text(loc["name"]),
                      subtitle: Text("${loc["city"]}: ${loc["details"]}"),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: List.generate(5, (i) {
                          return Icon(
                            i < (loc["rating"] ?? 0)
                                ? Icons.star
                                : Icons.star_border,
                            color: Colors.orange,
                            size: 20,
                          );
                        }),
                      ),
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) =>
                                    LocationDetailPage(loc: loc)));
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: buildBottomNav(),
    );
  }

  Drawer buildDrawer(BuildContext context) {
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
              widget.onSelectPage(0);
              Navigator.pop(context);
            },
          ),
          ListTile(
            title: const Text('Search'),
            leading: const Icon(Icons.search),
            onTap: () {
              widget.onSelectPage(1);
              Navigator.pop(context);
            },
          ),
          ListTile(
            title: const Text('Settings'),
            leading: const Icon(Icons.settings),
            onTap: () {
              widget.onSelectPage(2);
              Navigator.pop(context);
            },
          ),
          const Spacer(),
          ListTile(
            title: const Text('Logout'),
            leading: const Icon(Icons.logout),
            onTap: () {},
          )
        ],
      ),
    );
  }

  BottomNavigationBar buildBottomNav() {
    return BottomNavigationBar(
      backgroundColor: Colors.blue,
      currentIndex: 1,
      onTap: widget.onSelectPage,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home, color: Colors.white), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.search, color: Colors.white), label: 'Search'),
        BottomNavigationBarItem(icon: Icon(Icons.settings, color: Colors.white), label: 'Settings'),
      ],
    );
  }
}
