import 'stadium.dart';

class FavoriteManager {
  // สร้างรายการ List สำหรับเก็บสนามที่ชอบแบบส่วนกลาง
  static List<Stadium> favoriteStadiums = [];

  static void add(Stadium stadium) {
    // ป้องกันการเพิ่มซ้ำ
    if (!favoriteStadiums.any((item) => item.id == stadium.id)) {
      favoriteStadiums.add(stadium);
    }
  }

  static void remove(Stadium stadium) {
    favoriteStadiums.removeWhere((item) => item.id == stadium.id);
  }
}