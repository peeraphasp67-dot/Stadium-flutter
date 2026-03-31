import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'stadium.dart';
import 'detail_page.dart';
import 'favorite_manager.dart'; // เพิ่ม import นี้

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  // รายการหน้าจอที่สลับไปมา
  final List<Widget> _widgetOptions = <Widget>[
    const StadiumListSection(),
    const FavoriteListSection(), // หน้าแสดงรายการที่กด Like ไว้
    const ContactUsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: _widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        unselectedItemColor: Colors.white60,
        selectedItemColor: const Color(0xFFE50914),
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.favorite), label: 'Favorite'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person), label: 'Contact Us'),
        ],
      ),
    );
  }
}

// --- หน้าแสดงรายการสนามบอล (Home) ---
class StadiumListSection extends StatelessWidget {
  const StadiumListSection({super.key});

  Future<List<Stadium>> fetchData() async {
    final response = await http
        .get(Uri.parse('https://api-attraction-mu.vercel.app/attractions'));
    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse.map((data) => Stadium.fromJson(data)).toList();
    }
    throw Exception('Failed to load data');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
          title: const Text("STADIUM HUB"),
          backgroundColor: Colors.black,
          centerTitle: true),
      body: FutureBuilder<List<Stadium>>(
        future: fetchData(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                Stadium item = snapshot.data![index];
                return GestureDetector(
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => DetailPage(stadium: item))),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                        color: const Color(0xFF141414),
                        borderRadius: BorderRadius.circular(10)),
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(10)),
                          child: Image.network(item.coverimage,
                              height: 200,
                              width: double.infinity,
                              fit: BoxFit.cover),
                        ),
                        ListTile(
                          title: Text(item.name,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold)),
                          trailing: Text("⭐ ${item.rating}",
                              style: const TextStyle(color: Colors.amber)),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }
          return const Center(
              child: CircularProgressIndicator(color: Color(0xFFE50914)));
        },
      ),
    );
  }
}

// --- หน้าแสดงรายการที่ถูกใจ (Favorite) ---
class FavoriteListSection extends StatelessWidget {
  const FavoriteListSection({super.key});

  @override
  Widget build(BuildContext context) {
    var favList = FavoriteManager.favoriteStadiums;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
          title: const Text("MY FAVORITES"),
          backgroundColor: Colors.black,
          centerTitle: true),
      body: favList.isEmpty
          ? const Center(
              child: Text("No favorites yet",
                  style: TextStyle(color: Colors.white38)))
          : ListView.builder(
              itemCount: favList.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Image.network(favList[index].coverimage,
                      width: 50, fit: BoxFit.cover),
                  title: Text(favList[index].name,
                      style: const TextStyle(color: Colors.white)),
                  subtitle: Text(favList[index].location,
                      style: const TextStyle(color: Colors.white54)),
                );
              },
            ),
    );
  }
}

// --- หน้าข้อมูลติดต่อ (Contact Us) ---
class ContactUsPage extends StatelessWidget {
  const ContactUsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          CircleAvatar(
              radius: 50,
              backgroundColor: Color(0xFFE50914),
              child: Icon(Icons.person, size: 50, color: Colors.white)),
          SizedBox(height: 20),
          Text("นาย พีรภาส พันธุ์โอภาส ",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold)),
          Text("รหัสนักศึกษา: 6705010-dit207",
              style: TextStyle(color: Colors.white70, fontSize: 16)),
        ],
      ),
    );
  }
}
