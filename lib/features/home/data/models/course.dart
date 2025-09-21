
// Model data sederhana untuk kursus
class Course {
  final String title;
  final String instructor;
  final double progress; // 0.0 - 1.0
  final int totalHours;
  final bool isCompleted;

  Course({
    required this.title,
    required this.instructor,
    this.progress = 0.0,
    this.totalHours = 0,
    this.isCompleted = false,
  });
}