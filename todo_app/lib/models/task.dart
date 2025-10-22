// class Task {
//   String id;
//   String title;
//   bool isCompleted;

//   Task({required this.id, required this.title, this.isCompleted = false});

//   // Chuyển Task thành Map để lưu vào local storage
//   Map<String, dynamic> toJson() {
//     return {'id': id, 'title': title, 'isCompleted': isCompleted};
//   }

//   // Tạo Task từ Map
//   factory Task.fromJson(Map<String, dynamic> json) {
//     return Task(
//       id: json['id'],
//       title: json['title'],
//       isCompleted: json['isCompleted'],
//     );
//   }
// }

import 'package:flutter/material.dart';

class Task {
  String id;
  String title;
  bool isCompleted;
  DateTime? dueDate; // Ngày hết hạn
  int priority; // Độ ưu tiên: 1 = Cao, 2 = Trung bình, 3 = Thấp

  Task({
    required this.id,
    required this.title,
    this.isCompleted = false,
    this.dueDate,
    this.priority = 2, // Mặc định là Trung bình
  });

  // Chuyển Task thành Map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'isCompleted': isCompleted,
      'dueDate': dueDate?.toIso8601String(),
      'priority': priority,
    };
  }

  // Tạo Task từ Map
  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'],
      title: json['title'],
      isCompleted: json['isCompleted'],
      dueDate: json['dueDate'] != null ? DateTime.parse(json['dueDate']) : null,
      priority: json['priority'] ?? 2,
    );
  }

  // Lấy tên mức độ ưu tiên
  String getPriorityName() {
    switch (priority) {
      case 1:
        return 'Cao';
      case 2:
        return 'Trung bình';
      case 3:
        return 'Thấp';
      default:
        return 'Trung bình';
    }
  }

  // Lấy màu theo mức độ ưu tiên
  Color getPriorityColor() {
    switch (priority) {
      case 1:
        return Colors.red;
      case 2:
        return Colors.orange;
      case 3:
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  // Kiểm tra task đã quá hạn chưa
  bool isOverdue() {
    if (dueDate == null || isCompleted) return false;
    return DateTime.now().isAfter(dueDate!);
  }
}
