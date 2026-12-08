import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  final String page;
  final String profileUrl;

  const MyHomePage({
    super.key,
    required this.page,
    required this.profileUrl,
  });

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: Container(
          constraints: const BoxConstraints(
            maxWidth: 1100,
          ),
          padding: const EdgeInsets.all(40),
          child: _buildContent(),
        ),
      ),
    );
  }

  Widget _buildContent() {
    if (widget.page == 'About') {
      return _aboutPage();
    }

    if (widget.page == 'Contact') {
      return _contactPage();
    }

    return _homePage();
  }

  Widget _homePage() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Hallo, Perkenalkan Saya',
                style: TextStyle(
                  color: Colors.blue,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              const Text(
                'Kelvin',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              const Text(
                'Selamat Datang Ke Portofolio Saya',
                style: TextStyle(
                  fontSize: 23,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Saya Adalah Mahasiswa ITBSS'
                    ' Dengan Jurusan Bisnis Digital',
                style: TextStyle(fontSize: 17),
              ),
            ],
          ),
        ),

        const SizedBox(width: 50),

        // Gambar muka menggunakan Link URL di halaman pertama
        Expanded(
          child: Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(25),
              child: Image.network(
                widget.profileUrl,
                height: 350,
                width: 350,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 350,
                    width: 350,
                    color: Colors.grey.shade300,
                    child: const Icon(Icons.person, size: 120),
                  );
                },
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _aboutPage() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'About Me',
          style: TextStyle(
            fontSize: 38,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 20),

        const Text(
          'Hello! I am a student who enjoys learning '
              'programming, technology, and creating applications.',
          style: TextStyle(fontSize: 19),
        ),

        const SizedBox(height: 30),

        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.network(
            widget.profileUrl,
            height: 250,
            width: 250,
            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  }

  Widget _contactPage() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Contact Me',
          style: TextStyle(
            fontSize: 38,
            fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(height: 20),

        Text(
          'Feel free to contact me through my social media.',
          style: TextStyle(fontSize: 19),
        ),
      ],
    );
  }
}