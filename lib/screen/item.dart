import 'package:flutter/material.dart';
import '../models/activity_model.dart';
import 'activity_card.dart';
import 'add_activity_screen.dart';

class Item extends StatefulWidget {
  const Item({super.key});

  @override
  State<Item> createState() => _ItemState();
}

class _ItemState extends State<Item> {
  void _navigateAndRefresh() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddActivityScreen()),
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final academicActivities = activityList.where((act) => act.category == ActivityCategory.academic).toList();
    final sportsActivities = activityList.where((act) => act.category == ActivityCategory.sports).toList();
    final volunteerActivities = activityList.where((act) => act.category == ActivityCategory.volunteer).toList();
    final socialActivities = activityList.where((act) => act.category == ActivityCategory.social).toList();

    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('RMUTR Activities'),
          bottom: const TabBar(
            isScrollable: true,
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(icon: Icon(Icons.grid_view_sharp), text: 'ทั้งหมด'),
              Tab(icon: Icon(Icons.school), text: 'วิชาการ'),
              Tab(icon: Icon(Icons.sports_soccer), text: 'กีฬา'),
              Tab(icon: Icon(Icons.volunteer_activism), text: 'จิตอาสา'),
              Tab(icon: Icon(Icons.people), text: 'สังคม'),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: _navigateAndRefresh,
          child: const Icon(Icons.add),
        ),
        body: TabBarView(
          children: [
            ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: activityList.length,
              itemBuilder: (context, index) {
                final activity = activityList[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: ActivityCard(activity: activity),
                );
              },
            ),
            academicActivities.isEmpty
                ? const Center(child: Text('ไม่มีกิจกรรมในหมวดหมู่นี้'))
                : ListView.builder(
                    padding: const EdgeInsets.all(16.0),
                    itemCount: academicActivities.length,
                    itemBuilder: (context, index) {
                      final activity = academicActivities[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: ActivityCard(activity: activity),
                      );
                    },
                  ),
            sportsActivities.isEmpty
                ? const Center(child: Text('ไม่มีกิจกรรมในหมวดหมู่นี้'))
                : ListView.builder(
                    padding: const EdgeInsets.all(16.0),
                    itemCount: sportsActivities.length,
                    itemBuilder: (context, index) {
                      final activity = sportsActivities[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: ActivityCard(activity: activity),
                      );
                    },
                  ),
            volunteerActivities.isEmpty
                ? const Center(child: Text('ไม่มีกิจกรรมในหมวดหมู่นี้'))
                : ListView.builder(
                    padding: const EdgeInsets.all(16.0),
                    itemCount: volunteerActivities.length,
                    itemBuilder: (context, index) {
                      final activity = volunteerActivities[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: ActivityCard(activity: activity),
                      );
                    },
                  ),
            socialActivities.isEmpty
                ? const Center(child: Text('ไม่มีกิจกรรมในหมวดหมู่นี้'))
                : ListView.builder(
                    padding: const EdgeInsets.all(16.0),
                    itemCount: socialActivities.length,
                    itemBuilder: (context, index) {
                      final activity = socialActivities[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: ActivityCard(activity: activity),
                      );
                    },
                  ),
          ],
        ),
      ),
    );
  }
}
