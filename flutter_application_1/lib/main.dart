import 'package:flutter/material.dart';

void main() {
  runApp(const HabitTrackerApp());
}

class HabitTrackerApp extends StatelessWidget {
  const HabitTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Habit Tracker',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HabitListScreen(),
    );
  }
}

// Model data sederhana untuk Habit
class Habit {
  String name;
  bool isDone;
  Habit({required this.name, this.isDone = false});
}

class HabitListScreen extends StatefulWidget {
  const HabitListScreen({super.key});

  @override
  State<HabitListScreen> createState() => _HabitListScreenState();
}

class _HabitListScreenState extends State<HabitListScreen> {
  // 1. Daftar Habit awal
  List<Habit> habits = [
    Habit(name: "Minum Air"),
    Habit(name: "Belajar Flutter"),
  ];

  // Fungsi menambah habit
  void _addHabit(String name) {
    setState(() {
      habits.add(Habit(name: name));
    });
  }

  // Fungsi menghapus habit
  void _deleteHabit(int index) {
    setState(() {
      habits.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Habit Tracker")),
      body: ListView.builder(
        itemCount: habits.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Checkbox(
              value: habits[index].isDone,
              onChanged: (bool? value) {
                // 2. Menandai habit selesai
                setState(() {
                  habits[index].isDone = value!;
                });
              },
            ),
            title: Text(
              habits[index].name,
              style: TextStyle(
                decoration: habits[index].isDone 
                    ? TextDecoration.lineThrough 
                    : TextDecoration.none,
              ),
            ),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => _deleteHabit(index), // 3. Menghapus habit
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          // Berpindah ke layar tambah (Tampilan ke-2)
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddHabitScreen()),
          );
          if (result != null) _addHabit(result);
        },
      ),
    );
  }
}

// Halaman Kedua untuk Menambah Habit
class AddHabitScreen extends StatelessWidget {
  const AddHabitScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Habit")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(labelText: "Nama Aktivitas"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, controller.text),
              child: const Text("Simpan Habit"),
            )
          ],
        ),
      ),
    );
  }
}