import 'package:flutter/material.dart';
import 'package:desalokale/Page/Verifikasi/widget/text_field.dart';

class Verifikasi extends StatefulWidget {
  const Verifikasi({super.key});

  @override
  State<Verifikasi> createState() => _VerifikasiState();
}

class _VerifikasiState extends State<Verifikasi> {
  final nikController = TextEditingController();
  final namaController = TextEditingController();
  final tanggalController = TextEditingController();
  final teleponController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFFFFFF),
              Color(0xFFB0F1BF),
              Color(0xFF08D5CE),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                const SizedBox(height: 10),
                Image.asset(
                  'assets/images/logo_biasa.png',
                  height: 60,
                ),
                const SizedBox(height: 30),
                const Text(
                  'Verifikasi Data Warga',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Biar kami bisa pastikan kamu bener-bener warga desa ini dan bisa akses seluruh layanan DesaLoka.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.black87,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 30),

                // Gunakan CustomTextField di sini
                CustomTextField(
                  label: 'NIK',
                  controller: nikController,
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 20),

                CustomTextField(
                  label: 'Nama Lengkap',
                  controller: namaController,
                ),
                const SizedBox(height: 20),

                CustomTextField(
                  label: 'Tanggal Lahir',
                  controller: tanggalController,
                  keyboardType: TextInputType.datetime,
                ),
                const SizedBox(height: 20),

                CustomTextField(
                  label: 'No. Telepon',
                  controller: teleponController,
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 40),

                SizedBox(
                  width: 200,
                  height: 45,
                  child: ElevatedButton(
                    onPressed: () {
                      debugPrint("Verifikasi: ${namaController.text}");
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF08A3D5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 3,
                    ),
                    child: const Text(
                      'Lanjutkan Verifikasi',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                Align(
                  alignment: Alignment.bottomRight,
                  child: const CircleAvatar(
                    radius: 18,
                    backgroundImage: AssetImage('assets/images/profile.jpg'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
