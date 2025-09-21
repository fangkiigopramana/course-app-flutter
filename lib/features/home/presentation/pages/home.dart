import 'package:course_app/common/styles/colors.dart';
import 'package:course_app/features/home/data/models/course.dart';
import 'package:flutter/material.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Contoh data kursus (bisa diambil dari API atau database)
  final List<Course> _courses = [
    Course(
        title: 'Pengantar Flutter Lanjutan',
        instructor: 'Budi Santoso',
        progress: 0.75,
        totalHours: 20),
    Course(
        title: 'Dasar-dasar UI/UX Design',
        instructor: 'Siti Aminah',
        progress: 1.0,
        totalHours: 15,
        isCompleted: true),
    Course(
        title: 'Manajemen Proyek Agile',
        instructor: 'Joko Susilo',
        progress: 0.20,
        totalHours: 10),
    Course(
        title: 'Pemrograman Python untuk Data Science',
        instructor: 'Ani Wijaya',
        progress: 0.50,
        totalHours: 25),
    Course(
        title: 'Strategi Pemasaran Digital',
        instructor: 'Dewi Lestari',
        progress: 0.0,
        totalHours: 12),
  ];

  @override
  Widget build(BuildContext context) {
    // Menghitung statistik
    final int totalCourses = _courses.length;
    final int completedCourses =
        _courses.where((course) => course.isCompleted).length;
    final int ongoingCourses = totalCourses - completedCourses;
    final int totalStudyHours =
        _courses.fold(0, (sum, course) => sum + course.totalHours);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Siswa'),
        backgroundColor: AppColors.primary,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              // Aksi saat tombol notifikasi ditekan
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Notifikasi ditekan!')),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        // Agar seluruh konten bisa digulir
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // --- Bagian Statistik ---
            const Text(
              'Statistik Belajar Anda',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildStatisticsCard(
              totalCourses: totalCourses,
              completedCourses: completedCourses,
              ongoingCourses: ongoingCourses,
              totalStudyHours: totalStudyHours,
            ),
            const SizedBox(height: 32),

            // --- Bagian Dashboard Kursus ---
            const Text(
              'Kursus Anda',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _courses.isEmpty
                ? const Center(
                    child: Text('Anda belum terdaftar di kursus apapun.'),
                  )
                : ListView.builder(
                    physics:
                        const NeverScrollableScrollPhysics(), // Menonaktifkan scroll ListView
                    shrinkWrap:
                        true, // Membuat ListView hanya mengambil ruang yang dibutuhkan
                    itemCount: _courses.length,
                    itemBuilder: (context, index) {
                      final course = _courses[index];
                      return _buildCourseCard(course);
                    },
                  ),
          ],
        ),
      ),
    );
  }

  // Widget untuk menampilkan kartu statistik
  Widget _buildStatisticsCard({
    required int totalCourses,
    required int completedCourses,
    required int ongoingCourses,
    required int totalStudyHours,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            _buildStatItem(
                'Total Kursus', totalCourses.toString(), Icons.book),
            const Divider(),
            _buildStatItem('Kursus Selesai', completedCourses.toString(),
                Icons.check_circle),
            const Divider(),
            _buildStatItem('Kursus Berlangsung', ongoingCourses.toString(),
                Icons.hourglass_empty),
            const Divider(),
            _buildStatItem('Total Jam Belajar', '$totalStudyHours Jam',
                Icons.timer_outlined),
          ],
        ),
      ),
    );
  }

  // Widget pembantu untuk item statistik
  Widget _buildStatItem(String title, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue, size: 28),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  // Widget untuk menampilkan kartu kursus
  Widget _buildCourseCard(Course course) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: InkWell(
        onTap: () {
          // Aksi saat kartu kursus ditekan
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Anda menekan kursus: ${course.title}')),
          );
          // Navigator.push(context, MaterialPageRoute(builder: (context) => CourseDetailPage(course: course)));
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                course.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Pengajar: ${course.instructor}',
                style: const TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 12),
              if (!course.isCompleted) // Tampilkan progres jika belum selesai
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Progress: ${(course.progress * 100).toInt()}%',
                      style: const TextStyle(fontSize: 14),
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: course.progress,
                      backgroundColor: Colors.grey[300],
                      color: Colors.blue,
                    ),
                  ],
                )
              else
                Row(
                  children: [
                    Icon(Icons.check_circle, color: Colors.green),
                    SizedBox(width: 8),
                    Text(
                      'Selesai',
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.green),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}