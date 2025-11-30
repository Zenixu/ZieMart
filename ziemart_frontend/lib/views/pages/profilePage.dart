import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:gap/gap.dart';
import '../../viewmodels/auth_provider.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Menggunakan Consumer untuk mendapatkan data dari AuthProvider
    return Consumer<AuthProvider>(
      builder: (context, auth, child) {
        // Jika user tidak login, tampilkan halaman kosong atau loading
        if (!auth.isLoggedIn) {
          return Scaffold(
            appBar: AppBar(title: const Text("Profil")),
            body: const Center(child: Text("Anda belum login.")),
          );
        }

        // Mendapatkan data user
        final user = auth.user!;

        return Scaffold(
          appBar: AppBar(
            title: const Text("Profil Saya"),
            backgroundColor: const Color(0xFF1565C0),
            foregroundColor: Colors.white,
            elevation: 2,
          ),
          body: ListView(
            padding: const EdgeInsets.all(20.0),
            children: [
              // Bagian Header Profil
              Center(
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 50,
                      backgroundColor: Color(0xFF1565C0),
                      child: Icon(Icons.person, size: 60, color: Colors.white),
                    ),
                    const Gap(12),
                    Text(
                      user.storeName ?? user.fullName ?? 'Nama Tidak Tersedia',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Gap(4),
                    Text(
                      '@${user.username}',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              const Gap(30),
              const Divider(),
              const Gap(10),

              // Informasi Akun
              _buildInfoTile(
                icon: Icons.email_outlined,
                title: "Email",
                subtitle: user.email,
              ),
              _buildInfoTile(
                icon: Icons.phone_outlined,
                title: "Nomor HP",
                subtitle: user.phoneNumber,
              ),
              _buildInfoTile(
                icon: user.role == 'seller' ? Icons.store_outlined : Icons.person_outline,
                title: "Role",
                subtitle: user.role == 'seller' ? 'Penjual' : 'Pembeli',
              ),
              
              const Gap(20),
              const Divider(),
              const Gap(20),

              // Tombol Logout
              ElevatedButton.icon(
                onPressed: () {
                  // Panggil fungsi logout dari provider
                  auth.logout();
                  
                  // Arahkan ke halaman login dan hapus semua riwayat navigasi
                  Navigator.of(context).pushNamedAndRemoveUntil(
                    '/loginPage',
                    (Route<dynamic> route) => false,
                  );
                },
                icon: const Icon(Icons.logout, color: Colors.white),
                label: const Text(
                  "LOGOUT",
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // Widget helper untuk menampilkan baris informasi
  Widget _buildInfoTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF1565C0)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle),
    );
  }
}
