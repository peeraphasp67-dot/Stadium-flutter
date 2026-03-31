import 'package:flutter/material.dart';
import 'stadium.dart';
import 'favorite_manager.dart'; // เพิ่ม import นี้

class DetailPage extends StatelessWidget {
  final Stadium stadium;
  const DetailPage({super.key, required this.stadium});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Image.network(stadium.coverimage, height: 350, width: double.infinity, fit: BoxFit.cover),
                Positioned(
                  top: 40, left: 20,
                  child: CircleAvatar(
                    backgroundColor: Colors.black.withOpacity(0.5),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(stadium.name, style: const TextStyle(fontSize: 28, color: Colors.white, fontWeight: FontWeight.bold)),
                  Text("Location: ${stadium.location}", style: const TextStyle(fontSize: 16, color: Colors.white70)),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(color: const Color(0xFFE50914), borderRadius: BorderRadius.circular(5)),
                        child: const Text("NEW", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(width: 15),
                      const Icon(Icons.star_rounded, color: Colors.amber, size: 22),
                      Text(" ${stadium.rating} / 5.0", style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                      const Spacer(),
                      Text("ID: ${stadium.id}", style: TextStyle(color: Colors.white24)),
                    ],
                  ),
                  const Divider(color: Colors.white24, height: 30),
                  
                  // ปุ่ม FAVORITE (แก้จากปุ่ม Play เดิม)
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE50914),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                      ),
                      onPressed: () {
                        FavoriteManager.add(stadium); // สั่งเพิ่มข้อมูลลง List
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${stadium.name} added to Favorites!'), backgroundColor: Colors.green),
                        );
                      },
                      icon: const Icon(Icons.favorite_border),
                      label: const Text("ADD TO FAVORITE", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  
                  const SizedBox(height: 25),
                  const Text("DETAIL:", style: TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(
                    stadium.detail,
                    style: const TextStyle(color: Colors.white, fontSize: 16, height: 1.6), // แก้จุดที่เคยแดงตรงนี้แล้ว
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}