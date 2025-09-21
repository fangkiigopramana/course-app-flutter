// lib/features/profile/presentation/pages/profile_page.dart
import 'package:course_app/common/styles/colors.dart';
import 'package:course_app/features/home/presentation/pages/home.dart';
import 'package:course_app/features/profile/presentation/widgets/profile_info_card.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // Contoh data pengguna (dalam aplikasi nyata, ini akan dari state management/backend)
  final String _userName = 'John Doe';
  final String _userEmail = 'john.doe@example.com';
  final String _userAvatarUrl = 'https://picsum.photos/200/200?random=1'; // Avatar dummy
  final int _coursesCompleted = 10;
  final int _totalHoursStudied = 150;

  // Fungsi untuk simulasi logout
  void _logout() {
    // Di sini Anda akan membersihkan data sesi pengguna (misal: token, user ID)
    // dan navigasi ke halaman login atau halaman awal aplikasi.
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Konfirmasi Logout'),
          content: const Text('Apakah Anda yakin ingin keluar?'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Batal'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Tutup dialog
                // Ganti dengan navigasi ke halaman Login atau Onboarding
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => const HomePage()), // Misal kembali ke home
                  (Route<dynamic> route) => false,
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Anda telah berhasil keluar.')),
                );
              },
              child: const Text('Logout', style: TextStyle(color: AppColors.error)),
            ),
          ],
        );
      },
    );
  }

  void _editProfile() {
    // Aksi untuk mengedit profil
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Fungsionalitas Edit Profil akan datang!')),
    );
    // Navigator.push(context, MaterialPageRoute(builder: (context) => EditProfilePage()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Saya'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            // Bagian Header Profil (Avatar & Nama)
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: AppColors.lightGrey,
                    backgroundImage: NetworkImage(_userAvatarUrl),
                    onBackgroundImageError: (exception, stackTrace) {
                      // Handle jika gambar gagal dimuat
                      debugPrint('Error loading avatar: $exception');
                    },
                    child: _userAvatarUrl.isEmpty
                        ? Icon(Icons.person, size: 60, color: AppColors.grey)
                        : null,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _userName,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _userEmail,
                    style: const TextStyle(
                      fontSize: 16,
                      color: AppColors.grey,
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),

            // Tombol Edit Profil
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _editProfile,
                icon: const Icon(Icons.edit),
                label: const Text('Edit Profil'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.accent,
                  foregroundColor: AppColors.black,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Bagian Informasi Umum
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Informasi Umum',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkGrey,
                ),
              ),
            ),
            const SizedBox(height: 10),
            ProfileInfoCard(
              icon: Icons.badge,
              title: 'Nama Lengkap',
              value: _userName,
            ),
            ProfileInfoCard(
              icon: Icons.mail,
              title: 'Email',
              value: _userEmail,
            ),
            // Tambahkan info lain seperti tanggal bergabung, lokasi, dll.
            const SizedBox(height: 30),

            // Bagian Statistik Kursus
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Statistik Kursus',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkGrey,
                ),
              ),
            ),
            const SizedBox(height: 10),
            ProfileInfoCard(
              icon: Icons.check_circle_outline,
              title: 'Kursus Selesai',
              value: '$_coursesCompleted Kursus',
            ),
            ProfileInfoCard(
              icon: Icons.timer,
              title: 'Total Jam Belajar',
              value: '$_totalHoursStudied Jam',
            ),
            // Tambahkan statistik lain yang relevan
            const SizedBox(height: 30),

            // Tombol Logout
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _logout,
                icon: const Icon(Icons.logout, color: AppColors.error),
                label: const Text('Logout', style: TextStyle(color: AppColors.error)),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.error),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20), // Memberi sedikit ruang di bawah
          ],
        ),
      ),
    );
  }
}