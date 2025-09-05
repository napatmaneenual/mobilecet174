// Enum สำหรับกำหนดประเภทของกิจกรรมเพื่อง่ายต่อการจัดการและกรองข้อมูล
enum ActivityCategory {
  academic('วิชาการ'),
  sports('กีฬา'),
  volunteer('จิตอาสา'),
  social('สังคม');

  const ActivityCategory(this.displayName);
  final String displayName; // ชื่อสำหรับแสดงผลบน UI
}

// สร้าง Enum สำหรับรูปภาพที่สามารถเลือกได้
enum ActivityImage {
  party('ปาร์ตี้', 'assets/images/01.png'),
  music('ดนตรี', 'assets/images/02.png'),
  football('ฟุตบอล', 'assets/images/03.png'),
  volunteer('ค่ายอาสา', 'assets/images/04.png'),
  study('ติวหนังสือ', 'assets/images/05.png');

  const ActivityImage(this.name, this.path);
  final String name;
  final String path;
}

// คลาสสำหรับเก็บข้อมูลของแต่ละกิจกรรม
class Activity {
  final String title;
  final String subtitle;
  final ActivityCategory category;
  final String location;
  final String dateTime;
  // เปลี่ยนจาก String imagePath เป็น ActivityImage
  final ActivityImage activityImage;

  // สร้าง getter เพื่อให้โค้ดเก่า (ActivityCard) ยังคงใช้งาน imagePath ได้เหมือนเดิม
  String get imagePath => activityImage.path;

  Activity({
    required this.title,
    required this.subtitle,
    required this.category,
    required this.location,
    required this.dateTime,
    required this.activityImage,
  });
}

// อัปเดตรายการกิจกรรมให้ใช้ ActivityImage enum
final List<Activity> activityList = [
  Activity(
    title: 'ปาร์ตี้ต้อนรับน้องใหม่',
    subtitle: 'กิจกรรมต้อนรับนักศึกษาใหม่สู่รั้ว RMUTR',
    category: ActivityCategory.social,
    location: 'โรงอาหารกลาง',
    dateTime: '10 สิงหาคม 2567, 18:00 น.',
    activityImage: ActivityImage.party,
  ),
  Activity(
    title: 'งานประกวดดนตรี',
    subtitle: 'แสดงความสามารถทางดนตรี ชิงทุนการศึกษา',
    category: ActivityCategory.social,
    location: 'หอประชุมใหญ่',
    dateTime: '15 สิงหาคม 2567, 17:00 น.',
    activityImage: ActivityImage.music,
  ),
  Activity(
    title: 'แข่งขันฟุตบอลประจำปี',
    subtitle: 'การแข่งขันฟุตบอลระหว่างคณะ',
    category: ActivityCategory.sports,
    location: 'สนามกีฬากลาง',
    dateTime: '20 สิงหาคม 2567, 09:00 น.',
    activityImage: ActivityImage.football,
  ),
  Activity(
    title: 'ค่ายอาสาพัฒนาชนบท',
    subtitle: 'ร่วมใจสร้างสรรค์ แบ่งปันเพื่อน้อง',
    category: ActivityCategory.volunteer,
    location: 'โรงเรียนบ้านหนองใหญ่',
    dateTime: '1-5 กันยายน 2567',
    activityImage: ActivityImage.volunteer,
  ),
  Activity(
    title: 'ติวเข้มก่อนสอบ Final',
    subtitle: 'เตรียมความพร้อมก่อนลงสนามสอบปลายภาค',
    category: ActivityCategory.academic,
    location: 'ห้องสมุด',
    dateTime: '10 กันยายน 2567, 13:00 น.',
    activityImage: ActivityImage.study,
  ),
];

