import 'package:flutter/material.dart';

class MobileMain extends StatefulWidget {
  final String page;
  final String profileUrl;

  const MobileMain({
    super.key,
    required this.page,
    required this.profileUrl,
  });

  @override
  State<MobileMain> createState() => _MobileMainState();
}

class _MobileMainState extends State<MobileMain> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(25),
        child: _buildContent(),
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
    return Column(
      children: [
        const SizedBox(height: 25),

        // Gambar muka menggunakan Link URL di halaman pertama
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.network(
            widget.profileUrl,
            height: 220,
            width: 220,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: 220,
                width: 220,
                color: Colors.grey.shade300,
                child: const Icon(Icons.person, size: 80),
              );
            },
          ),
        ),

        const SizedBox(height: 25),

        const Text(
          'Hallo, Nama Saya',
          style: TextStyle(
            fontSize: 18,
            color: Colors.blue,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        const Text(
          'Kelvin',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 15),

        const Text(
          'Welcome to My Personal Portfolio',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 19,
            color: Colors.black54,
          ),
        ),

        const SizedBox(height: 20),

        const Text(
          'I am a student who is interested in technology, '
              'web development, and programming.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16),
        ),

        const SizedBox(height: 70),
      ],
    );
  }

  Widget _aboutPage() {
    return Column(
      children: [
        const SizedBox(height: 30),

        const Text(
          'About Me',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 20),

        const Text(
          'Hello! I am a student who enjoys learning '
              'programming, technology, and creating applications.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 17),
        ),

        const SizedBox(height: 30),

        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.network(
            widget.profileUrl,
            height: 200,
            width: 200,
            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  }

  Widget _contactPage() {
    return const Column(
      children: [
        SizedBox(height: 30),

        Text(
          'Contact Me',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(height: 20),

        Text(
          'Feel free to contact me through my social media.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 17),
        ),
      ],
    );
  }
}