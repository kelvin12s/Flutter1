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
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String _selectedPage = 'Home';

  // Link foto wajah kamu
  final String profileUrl = 'https://scontent.cdninstagram.com/v/t51.82787-19/542920173_18057086777612027_4781242261799238058_n.jpg?stp=dst-jpg_s150x150_tt6&_nc_cat=110&ig_cache_key=GO1NXCD71g4j0yZAAKr5oEeBYlpCbmNDAQAB1501500j-ccb7-5&ccb=7-5&_nc_sid=669407&efg=eyJ2ZW5jb2RlX3RhZyI6InByb2ZpbGVfcGljLnd3dy4xMDgwLkMzIn0%3D&_nc_ohc=QdAlaDoWLDsQ7kNvwHXwvhg&_nc_oc=Adqbt4-TtKntnnT8soXqb4aXEHaB2nvUToGi82VO8ij1xA3D1IZsKdMZJm6bsczsJsk&_nc_zt=24&_nc_ht=scontent.cdninstagram.com&_nc_gid=3BAMIE26HmvivzMhevx0PA&_nc_ss=7b789&_nc_ct=FQQ1Ciw8FQIVAgAAAA&oh=00_AQXY_vqKhQkDEx9E70joI4zUELY_UESUlvnmRzSNkgyuOA&oe=6B1DDF51';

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
        width: 32,
        height: 32,
      ),
      tooltip: asset.split('/').last,
    );
  }

  // Panel Garis 3 yang memanjang penuh dari atas sampai bawah di sebelah kiri
  Widget _fullHeightProfileDrawer() {
    return Drawer(
      width: 300,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.zero,
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  icon: const Icon(Icons.close, size: 28),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),

              const SizedBox(height: 15),

              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  profileUrl,
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 220,
                      width: double.infinity,
                      color: Colors.grey.shade200,
                      child: const Icon(
                        Icons.person,
                        size: 90,
                        color: Colors.grey,
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'My Profile',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Student & Developer',
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.black54,
                ),
              ),

              const Divider(height: 40),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _socialButton(
                    'assets/foto/instagram.svg',
                    'https://www.instagram.com/_kelviin5/',
                  ),
                  const SizedBox(width: 15),
                  _socialButton(
                    'assets/foto/twitter.svg',
                    'https://www.twitter.com/',
                  ),
                  const SizedBox(width: 15),
                  _socialButton(
                    'assets/foto/github.svg',
                    'https://www.github.com/',
                  ),
                ],
              ),

              const Spacer(),

              const Text(
                '© 2026 My Portfolio',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black45,
                ),
              ),
            ],
          ),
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
          key: _scaffoldKey,
          backgroundColor: const Color(0xFFF7F5DC),
          drawer: _fullHeightProfileDrawer(),

          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 1,
            automaticallyImplyLeading: false,
            // Semua tombol garis 3, Home, About, Contact dipindahkan ke sisi KIRI
            title: Row(
              children: [
                IconButton(
                  icon: const Icon(
                    Icons.menu,
                    size: 30,
                  ),
                  onPressed: () {
                    _scaffoldKey.currentState?.openDrawer();
                  },
                ),
                const SizedBox(width: 8),
                if (!isMobile) ...[
                  _navButton('Home'),
                  _navButton('About'),
                  _navButton('Contact'),
                  const SizedBox(width: 16),
                ],
                const Text(
                  'My Portfolio',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          body: Stack(
            children: [
              Positioned.fill(
                child: isMobile
                    ? MobileMain(
                  page: _selectedPage,
                  profileUrl: profileUrl,
                )
                    : MyHomePage(
                  page: _selectedPage,
                  profileUrl: profileUrl,
                ),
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
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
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
        });
      },
      child: Text(
        page,
        style: TextStyle(
          color: _selectedPage == page ? Colors.blue : Colors.black,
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
        });
      },
      child: Text(
        page,
        style: TextStyle(
          color: _selectedPage == page ? Colors.blue : Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}