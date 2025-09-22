import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile Diri',
      theme: ThemeData(
        brightness: Brightness.dark, // Dark theme
        primarySwatch: Colors.blue,
        primaryColor: Colors.blue,
        scaffoldBackgroundColor: Color(0xFF0A0E27), // Dark blue background
        fontFamily: 'Inter',
      ),
      home: ProfileScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0A0E27), // Dark blue background
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hero Section
            _buildHeroSection(),
            // Services Section
            _buildServicesSection(),
            // Work Experience
            _buildWorkExperienceSection(),
          ],
        ),
      ),
    );
  }

  Widget _profileDetailItem(String label, String value) {
    return Column(
      children: [
        Text(
          '$label :',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.grey[400],
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 4),
        Text(
          value,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildHeroSection() {
    return Container(
      padding: EdgeInsets.all(20), // Kurangi padding untuk mobile
      child: Column( // Ubah dari Row ke Column untuk mobile friendly
        children: [
          // Text Section
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center, // Center align untuk mobile
              children: [
                Text(
                  'Halo',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.blue[300], // Light blue for accent
                  ),
                ),
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: 36, // Kurangi ukuran font untuk mobile
                      fontWeight: FontWeight.bold,
                      color: Colors.white, // White text on dark background
                    ),
                    children: [
                      TextSpan(text: "Saya "),
                      TextSpan(
                        text: "Najwan,",
                        style: TextStyle(color: Colors.blue[400]), // Blue highlight
                      ),
                    ],
                  ),
                ),
                Text(
                  'Informatika C\'23',
                  style: TextStyle(
                    fontSize: 36, // Kurangi ukuran font untuk mobile
                    fontWeight: FontWeight.bold,
                    color: Colors.white, // White text
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  'hanya pelajar biasa',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[400], // Light grey for dark theme
                    height: 1.5,
                  ),
                ),
                SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[600], // Blue button
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: Text('Profil Diri'),
                ),
              ],
            ),
          ),
          SizedBox(height: 30),
          // Profil Lengkap Card
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Color(0xFF1E2749), // Dark blue card background
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.blue[300]!, width: 1), // Blue border
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.2),
                  blurRadius: 10,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center, // Center alignment
              children: [
                Text(
                  'Profil Lengkap',
                  textAlign: TextAlign.center, // Center text alignment
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[300], // Blue title
                  ),
                ),
                SizedBox(height: 15),
                _profileDetailItem('Nama', 'Najwan Wi\'am Asroshan'),
                SizedBox(height: 15),
                _profileDetailItem('NIM', '2309106107'),
                SizedBox(height: 15),
                _profileDetailItem('Tanggal Lahir', '31 Maret 2005'),
              ],
            ),
          ),
          SizedBox(height: 30),
          // Image Section
          Container(
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 250, // Kurangi ukuran untuk mobile
                  height: 250,
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.2), // Blue accent background
                    borderRadius: BorderRadius.circular(125),
                  ),
                ),
                Container(
                  width: 200, // Ukuran gambar lebih kecil
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: AssetImage('assets/gueh.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Color(0xFF1E2749), // Dark blue card background
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.blue[300]!, width: 1), // Blue border
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blue.withOpacity(0.2),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Text(
                          '20 Tahun',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14, // Kurangi ukuran font
                            color: Colors.blue[300], // Blue text
                          ),
                        ),
                        Text(
                          'Umur',
                          style: TextStyle(
                            color: Colors.grey[400], // Light grey for dark theme
                            fontSize: 10, // Kurangi ukuran font
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServicesSection() {
    return Container(
      padding: EdgeInsets.all(40),
      color: Color(0xFF1E2749), // Dark blue section background
      child: Column(
        children: [
          Text(
            'Layanan Saya',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white, // White title
            ),
          ),
          SizedBox(height: 20),
          Text(
            'Apa yang saya tawarkan untuk proyek Anda',
            style: TextStyle(
              color: Colors.grey[400], // Light grey subtitle
              fontSize: 16,
            ),
          ),
          SizedBox(height: 40),
          Row(
            children: [
              Expanded(
                child: _serviceCard(
                  'Desain UX/UI',
                  'Membuat pengalaman pengguna yang intuitif dan menarik',
                  Icons.design_services,
                ),
              ),
              SizedBox(width: 20),
              Expanded(
                child: _serviceCard(
                  'Desain Web',
                  'Solusi desain web responsif dan modern',
                  Icons.web,
                ),
              ),
              SizedBox(width: 20),
              Expanded(
                child: _serviceCard(
                  'Landing Page',
                  'Landing page dengan konversi tinggi untuk bisnis Anda',
                  Icons.web_asset,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _serviceCard(String title, String description, IconData icon) {
    return Container(
      padding: EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Color(0xFF2A3284), // Darker blue card background
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.blue[300]!, width: 1), // Blue border
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 40,
            color: Colors.blue[300], // Blue icons
          ),
          SizedBox(height: 20),
          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white, // White title
            ),
          ),
          SizedBox(height: 10),
          Text(
            description,
            style: TextStyle(
              color: Colors.grey[400], // Light grey description
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkExperienceSection() {
    return Container(
      padding: EdgeInsets.all(40),
      color: Color(0xFF0A0E27), // Dark background
      child: Column(
        children: [
          Text(
            'Pengalaman Kerja Saya',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white, // White title
            ),
          ),
          SizedBox(height: 40),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  children: [
                    _experienceItem(
                      'Universitas Mulawarman',
                      'Mahasiswa Informatika',
                      '2023 - Sekarang',
                      Colors.blue[400]!, // Blue accent
                    ),
                    _experienceItem(
                      'SMAN 1 Tanah Grogot',
                      'Siswa SMA',
                      '2020 - 2023',
                      Colors.grey[500]!,
                    ),
                    _experienceItem(
                      'Kursus Programming',
                      'Belajar Coding',
                      '2022 - Sekarang',
                      Colors.blue[400]!, // Blue accent
                    ),
                  ],
                ),
              ),
              SizedBox(width: 40),
              Container(
                width: 2,
                height: 300,
                color: Colors.blue[300], // Blue timeline line
              ),
              SizedBox(width: 40),
              Expanded(
                child: Column(
                  children: [
                    _experienceItem(
                      'Pembelajaran Aktif',
                      'Belajar Teknologi & Programming',
                      '2023 - Sekarang',
                      Colors.blue[400]!, // Blue accent
                    ),
                    _experienceItem(
                      'Pengembangan Diri',
                      'Mengasah Skill IT & Design',
                      '2022 - Sekarang',
                      Colors.grey[500]!,
                    ),
                    _experienceItem(
                      'Project Personal',
                      'Membuat Aplikasi & Website',
                      '2023 - Sekarang',
                      Colors.blue[400]!, // Blue accent
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _experienceItem(String company, String role, String period, Color color) {
    return Container(
      margin: EdgeInsets.only(bottom: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 10),
              Text(
                company,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          SizedBox(height: 5),
          Padding(
            padding: EdgeInsets.only(left: 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  role,
                  style: TextStyle(
                    color: Colors.grey[400], // Light grey for dark theme
                    fontSize: 14,
                  ),
                ),
                Text(
                  period,
                  style: TextStyle(
                    color: Colors.grey[500], // Lighter grey for period
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWhyHireMeSection() {
    return Container(
      padding: EdgeInsets.all(40),
      color: Colors.grey[100],
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 300,
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(150),
              ),
              child: Center(
                child: CircleAvatar(
                  radius: 100,
                  backgroundImage: NetworkImage(
                    'https://images.unsplash.com/photo-1494790108755-2616b612b786?ixlib=rb-4.0.3&auto=format&fit=crop&w=400&q=80',
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: 40),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Why Hire me?',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  'I bring creativity, curiosity, and a passion for learning to every project and challenge.',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
                SizedBox(height: 30),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          Text(
                            '450+',
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Colors.orange,
                            ),
                          ),
                          Text(
                            'Projects Completed',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          Text(
                            '450+',
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Colors.orange,
                            ),
                          ),
                          Text(
                            'Happy Clients',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: Text('Connect with me'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}