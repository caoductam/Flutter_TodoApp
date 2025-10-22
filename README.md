# 📱 Todo App Pro - Flutter

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

**Ứng dụng quản lý công việc đầy đủ tính năng với Flutter**

[Tính năng](#-tính-năng) • [Cài đặt](#-cài-đặt) • [Hướng dẫn](#-hướng-dẫn-sử-dụng) • [Cấu trúc](#-cấu-trúc-project) • [Screenshots](#-screenshots)

</div>

---

## 📋 Mục lục

- [Giới thiệu](#-giới-thiệu)
- [Tính năng](#-tính-năng)
- [Yêu cầu](#-yêu-cầu)
- [Cài đặt](#-cài-đặt)
- [Cấu trúc Project](#-cấu-trúc-project)
- [Hướng dẫn sử dụng](#-hướng-dẫn-sử-dụng)
- [Công nghệ](#-công-nghệ-sử-dụng)
- [Screenshots](#-screenshots)
- [Roadmap](#-roadmap)
- [Đóng góp](#-đóng-góp)
- [License](#-license)

---

## 🎯 Giới thiệu

**Todo App Pro** là một ứng dụng quản lý công việc (To-do list) được xây dựng bằng Flutter, hỗ trợ lưu trữ offline với đầy đủ các tính năng:

- ✅ Thêm, sửa, xóa công việc
- 🚩 Phân loại theo mức độ ưu tiên
- 📅 Đặt ngày hết hạn và cảnh báo quá hạn
- 🔍 Lọc và sắp xếp công việc
- 💾 Lưu trữ dữ liệu offline
- 📊 Thống kê trực quan

---

## ✨ Tính năng

### 🎨 Quản lý công việc
- ➕ **Thêm công việc mới** với tên, mức độ ưu tiên và ngày hết hạn
- ✏️ **Sửa công việc** đã tạo bất cứ lúc nào
- ❌ **Xóa công việc** với tính năng hoàn tác (undo)
- ✅ **Đánh dấu hoàn thành** bằng checkbox

### 🚩 Mức độ ưu tiên
- 🔴 **Cao**: Công việc quan trọng, khẩn cấp
- 🟡 **Trung bình**: Công việc bình thường
- 🟢 **Thấp**: Công việc không gấp

### 📅 Quản lý thời gian
- 📆 Đặt ngày hết hạn cho công việc
- ⚠️ Cảnh báo tự động cho công việc quá hạn
- 🔔 Hiển thị trạng thái "Quá hạn" bằng màu đỏ

### 🔍 Lọc và sắp xếp
**Bộ lọc:**
- 📋 Tất cả công việc
- ✅ Chỉ công việc đã hoàn thành
- ⏳ Chỉ công việc chưa hoàn thành

**Sắp xếp:**
- 🚩 Theo mức độ ưu tiên (Cao → Thấp)
- 📅 Theo ngày hết hạn (Gần nhất → Xa nhất)
- 🔤 Theo tên (A → Z)

### 📊 Thống kê
- 📈 Tổng số công việc
- ✅ Số công việc đã hoàn thành
- ⚠️ Số công việc quá hạn

### 💾 Lưu trữ
- 💿 Lưu trữ dữ liệu offline với SharedPreferences
- 🔄 Dữ liệu được giữ nguyên khi đóng/mở lại app
- ⚡ Tải và lưu dữ liệu nhanh chóng

---

## 📦 Yêu cầu

- Flutter SDK: `>=3.0.0`
- Dart SDK: `>=3.0.0`
- Android Studio / VS Code
- Android/iOS Emulator hoặc thiết bị thật

---

## 🚀 Cài đặt

### 1️⃣ Clone repository

```bash
git clone https://github.com/yourusername/todo_app.git
cd todo_app
```

### 2️⃣ Cài đặt dependencies

```bash
flutter pub get
```

### 3️⃣ Chạy ứng dụng

```bash
# Chạy trên emulator/simulator
flutter run

# Chạy trên thiết bị cụ thể
flutter run -d <device_id>

# Chạy ở chế độ release
flutter run --release
```

### 4️⃣ Build APK (Android)

```bash
# Debug APK
flutter build apk --debug

# Release APK
flutter build apk --release

# Split APK theo architecture
flutter build apk --split-per-abi
```

### 5️⃣ Build App Bundle (Android)

```bash
flutter build appbundle
```

### 6️⃣ Build iOS

```bash
flutter build ios
```

---

## 📁 Cấu trúc Project

```
todo_app/
├── lib/
│   ├── main.dart                 # Entry point của app
│   ├── models/
│   │   └── task.dart             # Model cho Task
│   ├── services/
│   │   └── storage_service.dart  # Service quản lý local storage
│   └── screens/
│       └── todo_screen.dart      # Màn hình chính
├── pubspec.yaml                  # Dependencies và assets
├── README.md                     # File này
└── test/                         # Unit tests
```

### 📄 Chi tiết các file chính

#### `lib/main.dart`
Entry point của ứng dụng, khởi tạo MaterialApp và theme.

#### `lib/models/task.dart`
```dart
class Task {
  String id;              // ID duy nhất
  String title;           // Tên công việc
  bool isCompleted;       // Trạng thái hoàn thành
  DateTime? dueDate;      // Ngày hết hạn
  int priority;           // Mức độ ưu tiên (1-3)
}
```

#### `lib/services/storage_service.dart`
Quản lý việc lưu trữ và đọc dữ liệu từ SharedPreferences.

#### `lib/screens/todo_screen.dart`
Màn hình chính chứa toàn bộ UI và logic của app.

---

## 📖 Hướng dẫn sử dụng

### ➕ Thêm công việc mới

1. Nhấn nút **+** (Floating Action Button) ở góc dưới bên phải
2. Nhập tên công việc
3. Chọn mức độ ưu tiên: 🔴 Cao / 🟡 Trung bình / 🟢 Thấp
4. (Tùy chọn) Chọn ngày hết hạn bằng cách nhấn nút "Chọn ngày"
5. Nhấn nút **Thêm**

### ✏️ Sửa công việc

1. Nhấn icon **✏️ (Edit)** trên công việc muốn sửa
2. Thay đổi thông tin
3. Nhấn nút **Cập nhật**

### ✅ Đánh dấu hoàn thành

- Nhấn vào **Checkbox** bên trái công việc
- Công việc sẽ có gạch ngang và đổi màu xám

### ❌ Xóa công việc

1. Nhấn icon **🗑️ (Delete)** màu đỏ
2. Xuất hiện thông báo xác nhận
3. Có thể nhấn **Hoàn tác** trong vòng 3 giây

### 🔍 Lọc công việc

Sử dụng các chip ở trên danh sách:
- **Tất cả**: Hiển thị tất cả công việc
- **Hoàn thành**: Chỉ hiển thị công việc đã xong
- **Chưa xong**: Chỉ hiển thị công việc chưa hoàn thành

### 📊 Sắp xếp công việc

1. Nhấn icon **Sort** (⬍⬍) ở góc phải AppBar
2. Chọn kiểu sắp xếp:
   - 🚩 Theo Ưu tiên
   - 📅 Theo Hạn
   - 🔤 Theo Tên

---

## 🛠️ Công nghệ sử dụng

### Framework & Language
- **Flutter** `^3.0.0` - UI framework
- **Dart** `^3.0.0` - Programming language

### Packages chính

```yaml
dependencies:
  flutter:
    sdk: flutter
  shared_preferences: ^2.2.2  # Local storage
  intl: ^0.19.0               # Date formatting
```

### State Management
- **StatefulWidget** với **setState()** - Quản lý state cơ bản

### Local Storage
- **SharedPreferences** - Lưu trữ dữ liệu key-value

### UI Components
- **Material Design 3** - Design system
- **ListView.builder** - Render danh sách hiệu quả
- **Dialog & BottomSheet** - Modals
- **FilterChip & ChoiceChip** - Selection chips
- **SnackBar** - Thông báo

---

## 📱 Screenshots

### Màn hình chính
<img width="300" height="400" alt="image" src="https://github.com/user-attachments/assets/429fadf2-150a-4175-ace1-fbb75ed9659a" />

### Dialog thêm/sửa công việc
<img width="300" height="400" alt="image" src="https://github.com/user-attachments/assets/32a694f4-15b4-412e-b341-3cca1b2a5086" />

---

## 🗺️ Roadmap

### Version 1.0.0 ✅ (Current)
- [x] CRUD cơ bản
- [x] Mức độ ưu tiên
- [x] Ngày hết hạn
- [x] Lọc và sắp xếp
- [x] Local storage
- [x] Thống kê

### Version 1.1.0 (Planned)
- [ ] Dark mode
- [ ] Thêm categories/tags
- [ ] Search functionality
- [ ] Export/Import data

### Version 2.0.0 (Future)
- [ ] Cloud sync
- [ ] Reminder notifications
- [ ] Recurring tasks
- [ ] Collaboration features
- [ ] Analytics dashboard

---

### 📝 Coding Guidelines

- Tuân thủ [Effective Dart](https://dart.dev/guides/language/effective-dart)
- Viết code sạch và dễ đọc
- Comment cho các đoạn code phức tạp
- Viết unit tests cho các tính năng mới

---

## 📞 Liên hệ

- **GitHub**: [@yourusername](https://github.com/yourusername)
- **Email**: your.email@example.com
- **Website**: https://yourwebsite.com

---

## 📄 License

Project này được phát hành dưới [MIT License](LICENSE).

```
MIT License

Copyright (c) 2025 Your Name

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

## 🙏 Acknowledgments

- [Flutter Team](https://flutter.dev) - Framework tuyệt vời
- [Material Design](https://m3.material.io/) - Design system
- [Pub.dev](https://pub.dev) - Dart packages repository

---

## 📈 Stats

![GitHub stars](https://img.shields.io/github/stars/yourusername/todo_app?style=social)
![GitHub forks](https://img.shields.io/github/forks/yourusername/todo_app?style=social)
![GitHub watchers](https://img.shields.io/github/watchers/yourusername/todo_app?style=social)

---

<div align="center">

**Made with ❤️ and Flutter**

⭐ Nếu project này hữu ích, hãy cho một ngôi sao nhé! ⭐

</div>
