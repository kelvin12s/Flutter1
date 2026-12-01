
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';

import 'webmain.dart';
import 'mobilemain.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  bool _showMenu = false;
  String _selectedPage = 'Home';

  // Ganti dengan URL foto wajah kamu
  final String profileUrl = 'https://i.imgur.com/Yf4NKrK.png';

  Future<void> _openLink(String url) async {
    final Uri uri = Uri.parse(url);

    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    )) {
      debugPrint('Tidak dapat membuka $url');
    }
  }

  Widget _socialButton(String asset, String url) {
    return IconButton(
      onPressed: () => _openLink(url),
      icon: SvgPicture.asset(
        asset,
        width: 35,
        height: 35,
      ),
      tooltip: asset.split('/').last,
    );
  }

  Widget _profileMenu() {
    return Material(
      elevation: 8,
      borderRadius: BorderRadius.circular(18),
      color: Colors.white,
      child: Container(
        width: 270,
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                profileUrl,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 180,
                    color: Colors.grey.shade200,
                    child: const Icon(
                      Icons.person,
                      size: 80,
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              'My Profile',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _socialButton(
                  'assets/foto/instagram.svg',
                  'https://www.instagram.com/',
                ),
                const SizedBox(width: 12),

                _socialButton(
                  'assets/foto/twitter.svg',
                  'https://www.twitter.com/',
                ),
                const SizedBox(width: 12),

                _socialButton(
                  'assets/foto/github.svg',
                  'https://www.github.com/',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isMobile = constraints.maxWidth < 700;

        return Scaffold(
          backgroundColor: const Color(0xFFF7F5DC),

          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 1,
            title: const Text(
              'My Portfolio',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            actions: [
              if (!isMobile) ...[
                _navButton('Home'),
                _navButton('About'),
                _navButton('Contact'),
              ],

              IconButton(
                icon: Icon(
                  _showMenu ? Icons.close : Icons.menu,
                  size: 30,
                ),
                onPressed: () {
                  setState(() {
                    _showMenu = !_showMenu;
                  });
                },
              ),

              const SizedBox(width: 10),
            ],
          ),

          body: Stack(
            children: [
              Positioned.fill(
                child: isMobile
                    ? MobileMain(page: _selectedPage)
                    : MyHomePage(page: _selectedPage),
              ),

              if (_showMenu)
                Positioned(
                  top: 10,
                  right: 12,
                  child: _profileMenu(),
                ),

              if (isMobile)
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    color: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      vertical: 8,
                    ),
                    child: Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceEvenly,
                      children: [
                        _mobileNavButton('Home'),
                        _mobileNavButton('About'),
                        _mobileNavButton('Contact'),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _navButton(String page) {
    return TextButton(
      onPressed: () {
        setState(() {
          _selectedPage = page;
          _showMenu = false;
        });
      },
      child: Text(
        page,
        style: TextStyle(
          color: _selectedPage == page
              ? Colors.blue
              : Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _mobileNavButton(String page) {
    return TextButton(
      onPressed: () {
        setState(() {
          _selectedPage = page;
          _showMenu = false;
        });
      },
      child: Text(page),
    );
  }
}
