import 'package:flutter/material.dart';
import '../models/activity_model.dart';
import 'info_row.dart';
import 'activity_detail_screen.dart';

class ActivityCard extends StatelessWidget {
  final Activity activity;

  const ActivityCard({
    super.key,
    required this.activity,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // เมื่อกด ให้ทำการ Navigate ไปยังหน้า ActivityDetailScreen
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ActivityDetailScreen(activity: activity),
          ),
        );
      },
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // รูปภาพกิจกรรม
            ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
              ),
              child: Image.asset(
                activity.imagePath, // ใช้ข้อมูลจาก activity
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 180,
                    color: Colors.grey[200],
                    child: const Center(
                      child: Icon(
                        Icons.broken_image,
                        color: Colors.grey,
                        size: 40,
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ชื่อกิจกรรม
                  Text(
                    activity.title,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                  ),
                  const SizedBox(height: 4.0),
                  // รายละเอียดกิจกรรม
                  Text(
                    activity.subtitle,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                  ),
                  const SizedBox(height: 16.0),

                  // Row สำหรับแสดงหมวดหมู่ และ วันที่ในบรรทัดเดียวกัน
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // แสดงหมวดหมู่พร้อมไอคอน
                      Row(
                        children: [
                          Icon(
                            Icons.category, // สัญลักษณ์ประเภทกิจกรรม
                            color: Colors.blue,
                            size: 18,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            activity.category.displayName,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  fontSize: 14,
                                  color: Colors.grey[700],
                                ),
                          ),
                        ],
                      ),
                      // แสดงวันที่พร้อมไอคอน
                      Row(
                        children: [
                          Icon(
                            Icons.calendar_today_outlined, // สัญลักษณ์วันที่
                            color: Colors.blue,
                            size: 18,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            activity.dateTime,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  fontSize: 14,
                                  color: Colors.grey[700],
                                ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 8.0),

                  // ใช้ InfoRow สำหรับแสดงสถานที่พร้อมไอคอน
                  InfoRow(
                    icon: Icons.location_on_outlined,
                    text: activity.location,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
