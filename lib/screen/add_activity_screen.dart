import 'package:flutter/material.dart';
import '../models/activity_model.dart';

// หน้าสำหรับเพิ่มกิจกรรมใหม่
class AddActivityScreen extends StatefulWidget {
  const AddActivityScreen({super.key});

  @override
  State<AddActivityScreen> createState() => _AddActivityScreenState();
}

class _AddActivityScreenState extends State<AddActivityScreen> {
  final _formKey = GlobalKey<FormState>();

  // ตัวแปรสำหรับเก็บค่าจากฟอร์ม
  String? _title;
  String? _subtitle;
  String? _location;
  ActivityCategory? _selectedCategory;
  ActivityImage? _selectedImage; // ตัวแปรสำหรับเก็บรูปภาพที่เลือก
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  // ฟังก์ชันสำหรับแสดง Date Picker
  void _presentDatePicker() async {
    final now = DateTime.now();
    final firstDate = DateTime(now.year - 1, now.month, now.day);
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: firstDate,
      lastDate: DateTime(now.year + 5),
    );
    setState(() {
      _selectedDate = pickedDate;
    });
  }

  // ฟังก์ชันสำหรับแสดง Time Picker
  void _presentTimePicker() async {
    final now = TimeOfDay.now();
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: now,
    );
    setState(() {
      _selectedTime = pickedTime;
    });
  }

  // ฟังก์ชันสำหรับบันทึกข้อมูล
  void _saveActivity() {
    final isFormValid = _formKey.currentState!.validate();

    if (_selectedDate == null || _selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('กรุณาเลือกวันที่และเวลาให้ครบถ้วน'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (!isFormValid) {
      return;
    }

    _formKey.currentState!.save();

    final newActivity = Activity(
      title: _title!,
      subtitle: _subtitle!,
      category: _selectedCategory!,
      location: _location!,
      dateTime:
          '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year + 543}, ${_selectedTime!.format(context)}',
      activityImage: _selectedImage!, // บันทึกรูปภาพที่เลือก
    );

    activityList.add(newActivity);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('เพิ่มกิจกรรมใหม่'),
        backgroundColor: const Color(0xFF673AB7),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'ชื่องาน',
                  prefixIcon: Icon(Icons.title),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'กรุณากรอกชื่องาน';
                  }
                  return null;
                },
                onSaved: (value) {
                  _title = value;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'รายละเอียด',
                  prefixIcon: Icon(Icons.description),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'กรุณากรอกรายละเอียด';
                  }
                  return null;
                },
                onSaved: (value) {
                  _subtitle = value;
                },
              ),
              const SizedBox(height: 16),
              // Dropdown สำหรับเลือกรูปภาพ
              DropdownButtonFormField<ActivityImage>(
                value: _selectedImage,
                decoration: const InputDecoration(
                  labelText: 'เลือกรูปภาพ',
                  prefixIcon: Icon(Icons.image),
                  border: OutlineInputBorder(),
                ),
                items: ActivityImage.values.map((image) {
                  return DropdownMenuItem(
                    value: image,
                    child: Row(
                      children: [
                        Image.asset(image.path,
                            width: 30, height: 30, fit: BoxFit.cover),
                        const SizedBox(width: 10),
                        Text(image.name),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedImage = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'กรุณาเลือกรูปภาพ';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'สถานที่',
                  prefixIcon: Icon(Icons.location_on),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'กรุณากรอกสถานที่';
                  }
                  return null;
                },
                onSaved: (value) {
                  _location = value;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<ActivityCategory>(
                value: _selectedCategory,
                decoration: const InputDecoration(
                  labelText: 'ประเภทกิจกรรม',
                  prefixIcon: Icon(Icons.category),
                  border: OutlineInputBorder(),
                ),
                items: ActivityCategory.values.map((category) {
                  return DropdownMenuItem(
                    value: category,
                    child: Text(category.displayName),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedCategory = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'กรุณาเลือกประเภทกิจกรรม';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _selectedDate == null
                          ? 'ยังไม่ได้เลือกวันที่'
                          : 'วันที่: ${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year + 543}',
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.calendar_today),
                    onPressed: _presentDatePicker,
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _selectedTime == null
                          ? 'ยังไม่ได้เลือกเวลา'
                          : 'เวลา: ${_selectedTime!.format(context)}',
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.access_time),
                    onPressed: _presentTimePicker,
                  ),
                ],
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: _saveActivity,
                icon: const Icon(Icons.save),
                label: const Text('บันทึกกิจกรรม'),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

