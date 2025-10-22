// import 'package:flutter/material.dart';
// import '../models/task.dart';
// import '../services/storage_service.dart';

// class TodoScreen extends StatefulWidget {
//   const TodoScreen({Key? key}) : super(key: key);

//   @override
//   State<TodoScreen> createState() => _TodoScreenState();
// }

// class _TodoScreenState extends State<TodoScreen> {
//   final StorageService _storageService = StorageService();
//   final TextEditingController _taskController = TextEditingController();
//   List<Task> _tasks = [];
//   bool _isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _loadTasks();
//   }

//   // Tải tasks từ local storage
//   Future<void> _loadTasks() async {
//     final tasks = await _storageService.loadTasks();
//     setState(() {
//       _tasks = tasks;
//       _isLoading = false;
//     });
//   }

//   // Lưu tasks vào local storage
//   Future<void> _saveTasks() async {
//     await _storageService.saveTasks(_tasks);
//   }

//   // Thêm task mới
//   void _addTask() {
//     if (_taskController.text.trim().isEmpty) return;

//     setState(() {
//       _tasks.add(
//         Task(id: DateTime.now().toString(), title: _taskController.text.trim()),
//       );
//     });

//     _taskController.clear();
//     _saveTasks();
//   }

//   // Đánh dấu task hoàn thành/chưa hoàn thành
//   void _toggleTask(int index) {
//     setState(() {
//       _tasks[index].isCompleted = !_tasks[index].isCompleted;
//     });
//     _saveTasks();
//   }

//   // Xóa task
//   void _deleteTask(int index) {
//     setState(() {
//       _tasks.removeAt(index);
//     });
//     _saveTasks();
//   }

//   // Hiển thị dialog để thêm task
//   void _showAddTaskDialog() {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Thêm công việc mới'),
//         content: TextField(
//           controller: _taskController,
//           decoration: const InputDecoration(
//             hintText: 'Nhập tên công việc...',
//             border: OutlineInputBorder(),
//           ),
//           autofocus: true,
//           onSubmitted: (_) {
//             _addTask();
//             Navigator.pop(context);
//           },
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Hủy'),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               _addTask();
//               Navigator.pop(context);
//             },
//             child: const Text('Thêm'),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Todo App'),
//         backgroundColor: Colors.blue,
//         foregroundColor: Colors.white,
//       ),
//       body: _isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : _tasks.isEmpty
//           ? Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(Icons.task_alt, size: 80, color: Colors.grey[300]),
//                   const SizedBox(height: 16),
//                   Text(
//                     'Chưa có công việc nào',
//                     style: TextStyle(fontSize: 18, color: Colors.grey[600]),
//                   ),
//                 ],
//               ),
//             )
//           : ListView.builder(
//               itemCount: _tasks.length,
//               itemBuilder: (context, index) {
//                 final task = _tasks[index];
//                 return Card(
//                   margin: const EdgeInsets.symmetric(
//                     horizontal: 16,
//                     vertical: 8,
//                   ),
//                   child: ListTile(
//                     leading: Checkbox(
//                       value: task.isCompleted,
//                       onChanged: (_) => _toggleTask(index),
//                     ),
//                     title: Text(
//                       task.title,
//                       style: TextStyle(
//                         decoration: task.isCompleted
//                             ? TextDecoration.lineThrough
//                             : null,
//                         color: task.isCompleted ? Colors.grey : Colors.black,
//                       ),
//                     ),
//                     trailing: IconButton(
//                       icon: const Icon(Icons.delete, color: Colors.red),
//                       onPressed: () => _deleteTask(index),
//                     ),
//                   ),
//                 );
//               },
//             ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _showAddTaskDialog,
//         child: const Icon(Icons.add),
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     _taskController.dispose();
//     super.dispose();
//   }
// }

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/task.dart';
import '../services/storage_service.dart';

enum TaskFilter { all, completed, incomplete }

enum TaskSort { priority, dueDate, title }

class TodoScreen extends StatefulWidget {
  const TodoScreen({Key? key}) : super(key: key);

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final StorageService _storageService = StorageService();
  final TextEditingController _taskController = TextEditingController();
  List<Task> _tasks = [];
  bool _isLoading = true;
  TaskFilter _currentFilter = TaskFilter.all;
  TaskSort _currentSort = TaskSort.priority;

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  // Tải tasks từ local storage
  Future<void> _loadTasks() async {
    final tasks = await _storageService.loadTasks();
    setState(() {
      _tasks = tasks;
      _isLoading = false;
    });
    _sortTasks();
  }

  // Lưu tasks vào local storage
  Future<void> _saveTasks() async {
    await _storageService.saveTasks(_tasks);
  }

  // Sắp xếp tasks
  void _sortTasks() {
    setState(() {
      switch (_currentSort) {
        case TaskSort.priority:
          _tasks.sort((a, b) => a.priority.compareTo(b.priority));
          break;
        case TaskSort.dueDate:
          _tasks.sort((a, b) {
            if (a.dueDate == null && b.dueDate == null) return 0;
            if (a.dueDate == null) return 1;
            if (b.dueDate == null) return -1;
            return a.dueDate!.compareTo(b.dueDate!);
          });
          break;
        case TaskSort.title:
          _tasks.sort((a, b) => a.title.compareTo(b.title));
          break;
      }
    });
  }

  // Lọc tasks
  List<Task> get _filteredTasks {
    switch (_currentFilter) {
      case TaskFilter.completed:
        return _tasks.where((task) => task.isCompleted).toList();
      case TaskFilter.incomplete:
        return _tasks.where((task) => !task.isCompleted).toList();
      case TaskFilter.all:
      default:
        return _tasks;
    }
  }

  // Thêm task mới
  void _addTask(String title, DateTime? dueDate, int priority) {
    if (title.trim().isEmpty) return;

    setState(() {
      _tasks.add(
        Task(
          id: DateTime.now().toString(),
          title: title.trim(),
          dueDate: dueDate,
          priority: priority,
        ),
      );
    });

    _sortTasks();
    _saveTasks();
  }

  // Sửa task
  void _editTask(int index, String title, DateTime? dueDate, int priority) {
    if (title.trim().isEmpty) return;

    setState(() {
      _tasks[index].title = title.trim();
      _tasks[index].dueDate = dueDate;
      _tasks[index].priority = priority;
    });

    _sortTasks();
    _saveTasks();
  }

  // Đánh dấu task hoàn thành/chưa hoàn thành
  void _toggleTask(int index) {
    setState(() {
      _tasks[index].isCompleted = !_tasks[index].isCompleted;
    });
    _saveTasks();
  }

  // Xóa task
  void _deleteTask(int index) {
    final task = _tasks[index];
    setState(() {
      _tasks.removeAt(index);
    });
    _saveTasks();

    // Hiển thị Snackbar với nút Undo
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Đã xóa "${task.title}"'),
        action: SnackBarAction(
          label: 'Hoàn tác',
          onPressed: () {
            setState(() {
              _tasks.insert(index, task);
            });
            _sortTasks();
            _saveTasks();
          },
        ),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // Hiển thị dialog thêm/sửa task
  void _showTaskDialog({int? editIndex}) {
    final isEdit = editIndex != null;
    final task = isEdit ? _tasks[editIndex] : null;

    _taskController.text = task?.title ?? '';
    DateTime? selectedDate = task?.dueDate;
    int selectedPriority = task?.priority ?? 2;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(isEdit ? 'Sửa công việc' : 'Thêm công việc mới'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Tên công việc
                TextField(
                  controller: _taskController,
                  decoration: const InputDecoration(
                    labelText: 'Tên công việc',
                    hintText: 'Nhập tên công việc...',
                    border: OutlineInputBorder(),
                  ),
                  autofocus: !isEdit,
                ),
                const SizedBox(height: 16),

                // Mức độ ưu tiên
                const Text(
                  'Mức độ ưu tiên:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    ChoiceChip(
                      label: const Text('🔴 Cao'),
                      selected: selectedPriority == 1,
                      onSelected: (selected) {
                        setDialogState(() {
                          selectedPriority = 1;
                        });
                      },
                    ),
                    ChoiceChip(
                      label: const Text('🟡 Trung bình'),
                      selected: selectedPriority == 2,
                      onSelected: (selected) {
                        setDialogState(() {
                          selectedPriority = 2;
                        });
                      },
                    ),
                    ChoiceChip(
                      label: const Text('🟢 Thấp'),
                      selected: selectedPriority == 3,
                      onSelected: (selected) {
                        setDialogState(() {
                          selectedPriority = 3;
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Ngày hết hạn
                const Text(
                  'Ngày hết hạn:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () async {
                          final date = await showDatePicker(
                            context: context,
                            initialDate: selectedDate ?? DateTime.now(),
                            firstDate: DateTime.now(),
                            lastDate: DateTime.now().add(
                              const Duration(days: 365),
                            ),
                          );
                          if (date != null) {
                            setDialogState(() {
                              selectedDate = date;
                            });
                          }
                        },
                        icon: const Icon(Icons.calendar_today),
                        label: Text(
                          selectedDate != null
                              ? DateFormat('dd/MM/yyyy').format(selectedDate!)
                              : 'Chọn ngày',
                        ),
                      ),
                    ),
                    if (selectedDate != null)
                      IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          setDialogState(() {
                            selectedDate = null;
                          });
                        },
                      ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Hủy'),
            ),
            ElevatedButton(
              onPressed: () {
                if (isEdit) {
                  _editTask(
                    editIndex,
                    _taskController.text,
                    selectedDate,
                    selectedPriority,
                  );
                } else {
                  _addTask(
                    _taskController.text,
                    selectedDate,
                    selectedPriority,
                  );
                }
                _taskController.clear();
                Navigator.pop(context);
              },
              child: Text(isEdit ? 'Cập nhật' : 'Thêm'),
            ),
          ],
        ),
      ),
    );
  }

  // Widget hiển thị thống kê
  Widget _buildStatsBar() {
    final total = _tasks.length;
    final completed = _tasks.where((t) => t.isCompleted).length;
    final overdue = _tasks.where((t) => t.isOverdue()).length;

    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.blue.shade50,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem('Tổng', total.toString(), Icons.list, Colors.blue),
          _buildStatItem(
            'Hoàn thành',
            completed.toString(),
            Icons.check_circle,
            Colors.green,
          ),
          _buildStatItem(
            'Quá hạn',
            overdue.toString(),
            Icons.warning,
            Colors.red,
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Column(
      children: [
        Icon(icon, color: color, size: 28),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredTasks = _filteredTasks;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo App Pro'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          // Menu sắp xếp
          PopupMenuButton<TaskSort>(
            icon: const Icon(Icons.sort),
            onSelected: (sort) {
              setState(() {
                _currentSort = sort;
              });
              _sortTasks();
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: TaskSort.priority,
                child: Row(
                  children: [
                    Icon(Icons.flag, size: 20),
                    SizedBox(width: 8),
                    Text('Sắp xếp theo Ưu tiên'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: TaskSort.dueDate,
                child: Row(
                  children: [
                    Icon(Icons.calendar_today, size: 20),
                    SizedBox(width: 8),
                    Text('Sắp xếp theo Hạn'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: TaskSort.title,
                child: Row(
                  children: [
                    Icon(Icons.text_fields, size: 20),
                    SizedBox(width: 8),
                    Text('Sắp xếp theo Tên'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                _buildStatsBar(),

                // Bộ lọc
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FilterChip(
                        label: const Text('Tất cả'),
                        selected: _currentFilter == TaskFilter.all,
                        onSelected: (selected) {
                          setState(() {
                            _currentFilter = TaskFilter.all;
                          });
                        },
                      ),
                      const SizedBox(width: 8),
                      FilterChip(
                        label: const Text('Hoàn thành'),
                        selected: _currentFilter == TaskFilter.completed,
                        onSelected: (selected) {
                          setState(() {
                            _currentFilter = TaskFilter.completed;
                          });
                        },
                      ),
                      const SizedBox(width: 8),
                      FilterChip(
                        label: const Text('Chưa xong'),
                        selected: _currentFilter == TaskFilter.incomplete,
                        onSelected: (selected) {
                          setState(() {
                            _currentFilter = TaskFilter.incomplete;
                          });
                        },
                      ),
                    ],
                  ),
                ),

                // Danh sách tasks
                Expanded(
                  child: filteredTasks.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.task_alt,
                                size: 80,
                                color: Colors.grey[300],
                              ),
                              const SizedBox(height: 16),
                              Text(
                                _currentFilter == TaskFilter.all
                                    ? 'Chưa có công việc nào'
                                    : _currentFilter == TaskFilter.completed
                                    ? 'Chưa có công việc nào hoàn thành'
                                    : 'Tất cả công việc đã hoàn thành!',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          itemCount: filteredTasks.length,
                          itemBuilder: (context, filterIndex) {
                            final task = filteredTasks[filterIndex];
                            final originalIndex = _tasks.indexOf(task);

                            return Card(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              elevation: 2,
                              child: ListTile(
                                leading: Checkbox(
                                  value: task.isCompleted,
                                  onChanged: (_) => _toggleTask(originalIndex),
                                ),
                                title: Row(
                                  children: [
                                    // Icon ưu tiên
                                    Container(
                                      width: 8,
                                      height: 8,
                                      decoration: BoxDecoration(
                                        color: task.getPriorityColor(),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    // Tên task
                                    Expanded(
                                      child: Text(
                                        task.title,
                                        style: TextStyle(
                                          decoration: task.isCompleted
                                              ? TextDecoration.lineThrough
                                              : null,
                                          color: task.isCompleted
                                              ? Colors.grey
                                              : task.isOverdue()
                                              ? Colors.red
                                              : Colors.black,
                                          fontWeight: task.isOverdue()
                                              ? FontWeight.bold
                                              : FontWeight.normal,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                subtitle: task.dueDate != null
                                    ? Row(
                                        children: [
                                          Icon(
                                            Icons.calendar_today,
                                            size: 14,
                                            color: task.isOverdue()
                                                ? Colors.red
                                                : Colors.grey,
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            DateFormat(
                                              'dd/MM/yyyy',
                                            ).format(task.dueDate!),
                                            style: TextStyle(
                                              color: task.isOverdue()
                                                  ? Colors.red
                                                  : Colors.grey,
                                              fontWeight: task.isOverdue()
                                                  ? FontWeight.bold
                                                  : FontWeight.normal,
                                            ),
                                          ),
                                          if (task.isOverdue())
                                            const Text(
                                              ' (Quá hạn)',
                                              style: TextStyle(
                                                color: Colors.red,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                        ],
                                      )
                                    : null,
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    // Nút sửa
                                    IconButton(
                                      icon: const Icon(
                                        Icons.edit,
                                        color: Colors.blue,
                                      ),
                                      onPressed: () => _showTaskDialog(
                                        editIndex: originalIndex,
                                      ),
                                    ),
                                    // Nút xóa
                                    IconButton(
                                      icon: const Icon(
                                        Icons.delete,
                                        color: Colors.red,
                                      ),
                                      onPressed: () =>
                                          _deleteTask(originalIndex),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showTaskDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }

  @override
  void dispose() {
    _taskController.dispose();
    super.dispose();
  }
}
