import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/status_screen.dart';
import 'screens/post_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/alerts_screen.dart';
import 'widgets/app_header.dart';

void main() {
  runApp(const CivicIssueApp());
}

class CivicIssueApp extends StatelessWidget {
  const CivicIssueApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Civic Issues',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        primaryColor: Colors.orange,
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          elevation: 0,
          titleTextStyle: TextStyle(
            color: Colors.orange,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),
      ),
      home: const MainLayout(),
    );
  }
}

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(), // 0
    const StatusScreen(), // 1 -> Trending / Area Updates
    PostScreen(), // 2
    ExploreScreen(), // 3
    const AlertsScreen(), // 4
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppHeader(),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.orange),
              child: Text(
                "Menu",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),

            // Explore
            ListTile(
              leading: const Icon(Icons.explore, color: Colors.lightBlueAccent),
              title: const Text("Explore"),
              onTap: () {
                setState(() => _currentIndex = 3);
                Navigator.pop(context);
              },
            ),

            // Trending / Area Updates
            ListTile(
              leading: const Icon(Icons.trending_up, color: Colors.orange),
              title: const Text("Trending"),
              subtitle: const Text("For your area"),
              onTap: () {
                setState(() => _currentIndex = 1);
                Navigator.pop(context);
              },
            ),

            // Upvoted / Liked Posts
            ListTile(
              leading: const Icon(Icons.favorite, color: Colors.redAccent),
              title: const Text("Upvoted Posts"),
              onTap: () {
                // TODO: Navigate to liked/upvoted posts
                Navigator.pop(context);
              },
            ),

            // Communities
            ExpansionTile(
              leading: const Icon(Icons.people, color: Colors.blueAccent),
              title: const Text("Communities"),
              children: [
                ListTile(
                  title: const Text("Road Safety (Traffic Dept)"),
                  onTap: () {},
                ),
                ListTile(
                  title: const Text("Sanitation (Municipal Dept)"),
                  onTap: () {},
                ),
                ListTile(
                  title: const Text("Streetlights (Electrical Dept)"),
                  onTap: () {},
                ),
                ListTile(title: const Text("Parks & Recreation"), onTap: () {}),
                ListTile(title: const Text("Anna Nagar"), onTap: () {}),
                ListTile(title: const Text("T. Nagar"), onTap: () {}),
              ],
            ),

            const Divider(color: Colors.grey),
          ],
        ),
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.article), label: "Status"),
          BottomNavigationBarItem(icon: Icon(Icons.add_box), label: "Post"),
          BottomNavigationBarItem(icon: Icon(Icons.layers), label: "Explore"),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: "Alerts",
          ),
        ],
      ),
    );
  }
}
