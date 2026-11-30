import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vukan Marković | Senior Mobile Engineer',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: const Color(0xFF6366F1), // Indigo primary accent
        scaffoldBackgroundColor: const Color(0xFF0F172A), // Slate 900
        cardTheme: CardThemeData(
          color: const Color(0xFF1E293B), // Slate 800
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
          ),
        ),
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          headlineMedium: TextStyle(fontWeight: FontWeight.w700, color: Colors.white),
          titleLarge: TextStyle(fontWeight: FontWeight.w600, color: Colors.white),
          bodyLarge: TextStyle(color: Color(0xFF94A3B8), height: 1.6), // Slate 400
        ),
      ),
      home: const PortfolioHomePage(),
    );
  }
}

class PortfolioHomePage extends StatefulWidget {
  const PortfolioHomePage({super.key});

  @override
  State<PortfolioHomePage> createState() => _PortfolioHomePageState();
}

class _PortfolioHomePageState extends State<PortfolioHomePage> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _experienceKey = GlobalKey();
  final GlobalKey _appsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  static const String _linkedinUrl = 'https://www.linkedin.com/in/vukan-markovic/';
  static const String _githubUrl = 'https://github.com/vukan-markovic';
  static const String _pijaceNsPlayStoreUrl = 'https://play.google.com/store/apps/details?id=com.pijacens.pijaca_ns';

  Future<void> _openUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 900;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A).withValues(alpha: 0.9),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(2),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Color(0xFF6366F1), Color(0xFFA855F7)],
                ),
              ),
              child: const CircleAvatar(
                radius: 16,
                backgroundImage: AssetImage('assets/profile.jpg'),
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'Vukan Marković',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ],
        ),
        actions: isDesktop
            ? [
                _navButton('O meni', () => _scrollToSection(_aboutKey)),
                _navButton('Veštine', () => _scrollToSection(_skillsKey)),
                _navButton('Iskustvo', () => _scrollToSection(_experienceKey)),
                _navButton('Aplikacija', () => _scrollToSection(_appsKey)),
                _navButton('Kontakt', () => _scrollToSection(_contactKey)),
                const SizedBox(width: 16),
                ElevatedButton.icon(
                  onPressed: () => _openUrl(_githubUrl),
                  icon: const Icon(Icons.open_in_new, size: 16),
                  label: const Text('GitHub Profile'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6366F1),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
                const SizedBox(width: 24),
              ]
            : null,
      ),
      drawer: isDesktop
          ? null
          : Drawer(
              backgroundColor: const Color(0xFF1E293B),
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  DrawerHeader(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(3),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [Color(0xFF6366F1), Color(0xFFA855F7)],
                            ),
                          ),
                          child: const CircleAvatar(
                            radius: 32,
                            backgroundImage: AssetImage('assets/profile.jpg'),
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text('Vukan Marković', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white)),
                        const Text('Senior Mobile Engineer', style: TextStyle(color: Color(0xFF94A3B8), fontSize: 14)),
                      ],
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.person, color: Color(0xFF6366F1)),
                    title: const Text('O meni', style: TextStyle(color: Colors.white)),
                    onTap: () {
                      Navigator.pop(context);
                      _scrollToSection(_aboutKey);
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.stars, color: Color(0xFF6366F1)),
                    title: const Text('Veštine', style: TextStyle(color: Colors.white)),
                    onTap: () {
                      Navigator.pop(context);
                      _scrollToSection(_skillsKey);
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.work, color: Color(0xFF6366F1)),
                    title: const Text('Iskustvo', style: TextStyle(color: Colors.white)),
                    onTap: () {
                      Navigator.pop(context);
                      _scrollToSection(_experienceKey);
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.shop, color: Color(0xFF3DDC84)),
                    title: const Text('Izdvojena Aplikacija', style: TextStyle(color: Colors.white)),
                    onTap: () {
                      Navigator.pop(context);
                      _scrollToSection(_appsKey);
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.email, color: Color(0xFF6366F1)),
                    title: const Text('Kontakt', style: TextStyle(color: Colors.white)),
                    onTap: () {
                      Navigator.pop(context);
                      _scrollToSection(_contactKey);
                    },
                  ),
                  const Divider(color: Colors.white24, height: 32),
                  ListTile(
                    leading: const Icon(Icons.link, color: Colors.white),
                    title: const Text('LinkedIn', style: TextStyle(color: Colors.white)),
                    onTap: () => _openUrl(_linkedinUrl),
                  ),
                  ListTile(
                    leading: const Icon(Icons.code, color: Colors.white),
                    title: const Text('GitHub', style: TextStyle(color: Colors.white)),
                    onTap: () => _openUrl(_githubUrl),
                  ),
                ],
              ),
            ),
      body: SingleChildScrollView(
        controller: _scrollController,
        padding: EdgeInsets.symmetric(
          horizontal: isDesktop ? 80 : 20,
          vertical: 40,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HERO SECTION
            _buildHeroSection(isDesktop),
            const SizedBox(height: 80),

            // FEATURED APP SECTION (HIGHLIGHTED)
            Container(key: _appsKey),
            _buildSectionHeader('Izdvojeni Projekat • Google Play', Icons.star),
            const SizedBox(height: 16),
            _buildFeaturedAppCard(isDesktop),
            const SizedBox(height: 80),

            // ABOUT SECTION
            Container(key: _aboutKey),
            _buildSectionHeader('O meni', Icons.person_outline),
            const SizedBox(height: 16),
            _buildAboutCard(),
            const SizedBox(height: 80),

            // SKILLS SECTION
            Container(key: _skillsKey),
            _buildSectionHeader('Tehnologije & Veštine', Icons.terminal),
            const SizedBox(height: 16),
            _buildSkillsGrid(isDesktop),
            const SizedBox(height: 80),

            // EXPERIENCE SECTION
            Container(key: _experienceKey),
            _buildSectionHeader('Iskustvo & Projekti', Icons.rocket_launch_outlined),
            const SizedBox(height: 16),
            _buildExperienceList(isDesktop),
            const SizedBox(height: 80),

            // CONTACT SECTION
            Container(key: _contactKey),
            _buildSectionHeader('Povežimo se', Icons.connect_without_contact),
            const SizedBox(height: 16),
            _buildContactCard(isDesktop),
            const SizedBox(height: 80),

            // FOOTER
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  Widget _navButton(String text, VoidCallback onPressed) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFFCBD5E1),
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF3DDC84), size: 28),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildHeroSection(bool isDesktop) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final profileImageWidget = Center(
          child: Container(
            width: isDesktop ? 280 : 220,
            height: isDesktop ? 280 : 220,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [Color(0xFF6366F1), Color(0xFFA855F7), Color(0xFFEC4899)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF6366F1).withValues(alpha: 0.4),
                  blurRadius: 32,
                  spreadRadius: 4,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            padding: const EdgeInsets.all(5),
            child: const CircleAvatar(
              radius: 135,
              backgroundImage: AssetImage('assets/profile.jpg'),
            ),
          ),
        );

        final textContent = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF6366F1).withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: const Color(0xFF6366F1).withValues(alpha: 0.3)),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.circle, size: 10, color: Color(0xFF10B981)),
                  SizedBox(width: 8),
                  Text(
                    'Senior Mobile Software Engineer',
                    style: TextStyle(
                      color: Color(0xFF818CF8),
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            RichText(
              text: TextSpan(
                style: TextStyle(
                  fontSize: isDesktop ? 48 : 32,
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                  color: Colors.white,
                ),
                children: [
                  const TextSpan(text: 'Zdravo, ja sam '),
                  TextSpan(
                    text: 'Vukan Marković',
                    style: TextStyle(
                      foreground: Paint()
                        ..shader = const LinearGradient(
                          colors: [Color(0xFF818CF8), Color(0xFFC084FC)],
                        ).createShader(const Rect.fromLTWH(0, 0, 300, 70)),
                    ),
                  ),
                  const TextSpan(text: ' 👋\nSpecijalista za Flutter & Android razvoj'),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Inženjer sa bogatim iskustvom u razvoju visokoperformantnih mobilnih i cross-platform aplikacija. '
              'Fokusiran na moderan kôd, skalabilne arhitekture i vrhunsko korisničko iskustvo.',
              style: TextStyle(fontSize: 18, color: Color(0xFF94A3B8), height: 1.6),
            ),
            const SizedBox(height: 32),
            Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                ElevatedButton.icon(
                  onPressed: () => _openUrl(_linkedinUrl),
                  icon: const Icon(Icons.business_center, size: 20),
                  label: const Text('LinkedIn Profil'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0077B5),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () => _openUrl(_githubUrl),
                  icon: const Icon(Icons.code, size: 20),
                  label: const Text('GitHub Repozitorijumi'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    side: const BorderSide(color: Color(0xFF475569)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ],
            ),
          ],
        );

        if (isDesktop) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(flex: 3, child: textContent),
              const SizedBox(width: 50),
              Expanded(flex: 2, child: profileImageWidget),
            ],
          );
        }

        return Column(
          children: [
            profileImageWidget,
            const SizedBox(height: 36),
            textContent,
          ],
        );
      },
    );
  }

  Widget _buildFeaturedAppCard(bool isDesktop) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [const Color(0xFF1E293B), const Color(0xFF0F172A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFF3DDC84).withValues(alpha: 0.4), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF3DDC84).withValues(alpha: 0.15),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF3DDC84).withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.store, color: Color(0xFF3DDC84), size: 32),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Text(
                          'Pijace NS – Cene na pijacama',
                          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFF3DDC84),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'GOOGLE PLAY',
                            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 11),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Zvanična Android aplikacija za praćenje cena poljoprivrednih proizvoda na novosadskim pijacama',
                      style: TextStyle(color: Color(0xFF94A3B8), fontSize: 16),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            'Ključne karakteristike aplikacije:',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _featureChip(Icons.trending_up, 'Upoređivanje cena po pijacama'),
              _featureChip(Icons.update, 'Redovna ažuriranja i tačni podaci'),
              _featureChip(Icons.report, 'Slanje i prijava aktuelnih cena'),
              _featureChip(Icons.bolt, 'Brz i moderan Flutter UI'),
            ],
          ),
          const SizedBox(height: 28),
          const Text(
            'Pregled ekrana aplikacije (Screenshots):',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 260,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _screenshotCard('assets/screenshots/01-pijace.png', 'Pregled Pijaca'),
                const SizedBox(width: 16),
                _screenshotCard('assets/screenshots/02-cene-na-pijaci.png', 'Cene proizvoda'),
                const SizedBox(width: 16),
                _screenshotCard('assets/screenshots/03-prijava-cene.png', 'Prijava i unosi'),
              ],
            ),
          ),
          const SizedBox(height: 32),
          Center(
            child: ElevatedButton.icon(
              onPressed: () => _openUrl(_pijaceNsPlayStoreUrl),
              icon: const Icon(Icons.open_in_new, size: 20),
              label: const Text('Preuzmite aplikaciju sa Google Play Store-a', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF3DDC84),
                foregroundColor: Colors.black87,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 18),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                elevation: 4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _featureChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF334155),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: const Color(0xFF3DDC84)),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(color: Color(0xFFCBD5E1), fontSize: 13, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _screenshotCard(String assetPath, String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white24),
              boxShadow: [
                BoxShadow(color: Colors.black.withValues(alpha: 0.3), blurRadius: 8, offset: const Offset(0, 4)),
              ],
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.asset(
              assetPath,
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 13, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  Widget _buildAboutCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(28.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Profesionalni profil',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            SizedBox(height: 12),
            Text(
              'Kao Senior Software Engineer sa višegodišnjim iskustvom u mobilnim tehnologijama, '
              'moj fokus je na kreiranju skalabilnih, brzih i robusnih aplikacija za iOS i Android platforme. '
              'Posebno se ističem u arhitekturi mobilnih aplikacija (Clean Architecture, MVVM, BLoC), '
              'integraciji sa cloud servisima (Firebase, REST API, GraphQL) i optimizaciji performansi.',
              style: TextStyle(fontSize: 16, color: Color(0xFFCBD5E1), height: 1.7),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSkillsGrid(bool isDesktop) {
    final skills = [
      {'title': 'Flutter & Dart', 'level': 'Expert', 'icon': Icons.flutter_dash, 'color': Color(0xFF02569B)},
      {'title': 'Android Native (Kotlin/Java)', 'level': 'Advanced', 'icon': Icons.android, 'color': Color(0xFF3DDC84)},
      {'title': 'Jetpack Compose', 'level': 'Advanced', 'icon': Icons.widgets, 'color': Color(0xFF4285F4)},
      {'title': 'Firebase (Hosting, Auth, Firestore)', 'level': 'Expert', 'icon': Icons.local_fire_department, 'color': Color(0xFFFFCA28)},
      {'title': 'State Management (BLoC, Provider)', 'level': 'Expert', 'icon': Icons.account_tree, 'color': Color(0xFF9C27B0)},
      {'title': 'REST API & GraphQL', 'level': 'Advanced', 'icon': Icons.api, 'color': Color(0xFFE91E63)},
      {'title': 'Clean Architecture & Testing', 'level': 'Expert', 'icon': Icons.verified, 'color': Color(0xFF00BCD4)},
      {'title': 'CI/CD & App Publishing', 'level': 'Advanced', 'icon': Icons.build_circle, 'color': Color(0xFFFF9800)},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: isDesktop ? 4 : (MediaQuery.of(context).size.width > 600 ? 2 : 1),
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 2.2,
      ),
      itemCount: skills.length,
      itemBuilder: (context, index) {
        final item = skills[index];
        return Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: (item['color'] as Color).withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(item['icon'] as IconData, color: item['color'] as Color, size: 24),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['title'] as String,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.white),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item['level'] as String,
                        style: const TextStyle(fontSize: 12, color: Color(0xFF94A3B8)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildExperienceList(bool isDesktop) {
    final experiences = [
      {
        'title': 'Enterprise Mobile Solutions',
        'subtitle': 'Flutter & Android Development',
        'desc': 'Razvoj velikih mobilnih aplikacija za međunarodne klijente sa visokim standardima bezbednosti i performansi.',
        'tags': ['Flutter', 'Android', 'Kotlin', 'Firebase'],
      },
      {
        'title': 'Cross-Platform App Architecture',
        'subtitle': 'Modularna arhitektura & State Management',
        'desc': 'Implementacija modularne strukture i višekratnih komponenata radi brže nadogradnje i lakšeg održavanja koda.',
        'tags': ['BLoC', 'Clean Architecture', 'CI/CD'],
      },
      {
        'title': 'Open Source & Mentorship',
        'subtitle': 'Zajednica & Edukacija',
        'desc': 'Aktivno učešće u razvoju zajednice, edukaciji i deljenju znanja iz oblasti Flutter-a i Android ekosistema.',
        'tags': ['Open Source', 'Dart', 'Mentorship'],
      },
    ];

    return Column(
      children: experiences.map((exp) {
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        exp['title'] as String,
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                      const Icon(Icons.arrow_forward_ios, size: 14, color: Color(0xFF64748B)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    exp['subtitle'] as String,
                    style: const TextStyle(color: Color(0xFF818CF8), fontWeight: FontWeight.w600, fontSize: 14),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    exp['desc'] as String,
                    style: const TextStyle(color: Color(0xFF94A3B8), height: 1.5),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    children: (exp['tags'] as List<String>).map((tag) {
                      return Chip(
                        label: Text(tag, style: const TextStyle(fontSize: 12, color: Color(0xFFCBD5E1))),
                        backgroundColor: const Color(0xFF334155),
                        side: BorderSide.none,
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildContactCard(bool isDesktop) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          children: [
            const Text(
              'Otvoren za saradnju i nove projekte',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            const Text(
              'Slobodno me kontaktirajte putem LinkedIn profila ili pogledajte moje projekte na GitHub-u.',
              style: TextStyle(color: Color(0xFF94A3B8), fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 28),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 16,
              runSpacing: 16,
              children: [
                ElevatedButton.icon(
                  onPressed: () => _openUrl(_linkedinUrl),
                  icon: const Icon(Icons.work, size: 20),
                  label: const Text('LinkedIn (vukan-markovic)'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0077B5),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () => _openUrl(_githubUrl),
                  icon: const Icon(Icons.code, size: 20),
                  label: const Text('GitHub (vukan-markovic)'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF24292E),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return const Center(
      child: Column(
        children: [
          Divider(color: Colors.white12),
          SizedBox(height: 16),
          Text(
            '© 2026 Vukan Marković. Kreirano u Flutter Web-u & Hostovano na Firebase-u.',
            style: TextStyle(color: Color(0xFF64748B), fontSize: 13),
          ),
        ],
      ),
    );
  }
}
