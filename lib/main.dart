import 'package:flutter/material.dart';

void main() {
  runApp(const IndoFollowers());
}

const Color darkBg = Color(0xFF070B18);
const Color cardBg = Color(0xFF121C32);
const Color cyan = Color(0xFF42E8F5);
const Color purple = Color(0xFF9B7BFF);

class IndoFollowers extends StatelessWidget {
  const IndoFollowers({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'INDO FOLLOWERS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: darkBg,
        useMaterial3: true,
        colorScheme: const ColorScheme.dark(
          primary: cyan,
          secondary: purple,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController usernameController =
      TextEditingController();

  final TextEditingController topicController =
      TextEditingController();

  int currentPage = 0;

  String caption =
      'Selamat datang di INDO FOLLOWERS! 🇮🇩';

  bool task1 = false;
  bool task2 = false;
  bool task3 = false;
  bool task4 = false;

  @override
  void dispose() {
    usernameController.dispose();
    topicController.dispose();
    super.dispose();
  }

  void createCaption() {
    String topic = topicController.text.trim();

    if (topic.isEmpty) {
      topic = 'aktivitas hari ini';
    }

    setState(() {
      caption =
          'Halo semuanya! 🇮🇩\n\n'
          'Hari ini aku ingin berbagi tentang $topic.\n'
          'Terus dukung konten kreator Indonesia!\n\n'
          '#Indonesia #ReelsIndonesia '
          '#KreatorIndonesia #ExploreIndonesia';
    });
  }

  Widget makeCard(Widget child) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: cyan.withOpacity(0.20),
        ),
        boxShadow: [
          BoxShadow(
            color: cyan.withOpacity(0.04),
            blurRadius: 15,
          ),
        ],
      ),
      child: child,
    );
  }

  Widget heading(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.white54,
            ),
          ),
        ],
      ),
    );
  }

  Widget statBox(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Expanded(
      child: makeCard(
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 26),
            const SizedBox(height: 12),
            Text(
              value,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white54,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget growthTask(
    String title,
    String subtitle,
    IconData icon,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: makeCard(
        Row(
          children: [
            Icon(icon, color: cyan, size: 27),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Colors.white54,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget checklistItem(
    String title,
    bool value,
    ValueChanged<bool?> onChanged,
  ) {
    return CheckboxListTile(
      value: value,
      onChanged: onChanged,
      activeColor: cyan,
      dense: true,
      contentPadding: EdgeInsets.zero,
      controlAffinity: ListTileControlAffinity.leading,
      title: Text(
        title,
        style: const TextStyle(fontSize: 12),
      ),
    );
  }

  Widget dashboard() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [cyan, purple],
                ),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Icon(
                Icons.hub,
                color: darkBg,
                size: 29,
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'INDO FOLLOWERS',
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 17,
                      letterSpacing: 1,
                    ),
                  ),
                  Text(
                    'ORGANIC GROWTH STUDIO',
                    style: TextStyle(
                      color: cyan,
                      fontSize: 9,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.notifications_none,
              color: cyan,
              size: 27,
            ),
          ],
        ),

        const SizedBox(height: 30),

        const Text(
          'TUMBUH BERSAMA\nKOMUNITAS INDONESIA',
          style: TextStyle(
            fontSize: 27,
            height: 1.25,
            fontWeight: FontWeight.w900,
          ),
        ),

        const SizedBox(height: 9),

        const Text(
          'Bangun audiens nyata melalui konten berkualitas.',
          style: TextStyle(color: Colors.white60),
        ),

        const SizedBox(height: 24),

        makeCard(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.person, color: cyan),
                  SizedBox(width: 9),
                  Text(
                    'PROFIL INSTAGRAM',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              TextField(
                controller: usernameController,
                decoration: InputDecoration(
                  hintText: '@username Instagram',
                  filled: true,
                  fillColor: darkBg,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(13),
                  ),
                ),
              ),
              const SizedBox(height: 9),
              const Text(
                'Tidak memerlukan password Instagram.',
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.white54,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 15),

        Row(
          children: [
            statBox(
              'BIAYA APLIKASI',
              'Rp0',
              Icons.savings,
              cyan,
            ),
            const SizedBox(width: 12),
            statBox(
              'PERTUMBUHAN',
              'Organik',
              Icons.trending_up,
              purple,
            ),
          ],
        ),

        const SizedBox(height: 27),

        heading(
          'PUSAT PERTUMBUHAN',
          'Bangun komunitas secara alami',
        ),

        growthTask(
          'Buat konten Reels',
          'Bagikan video kreatif secara konsisten.',
          Icons.video_library,
        ),

        growthTask(
          'Bangun interaksi',
          'Balas komentar dan hargai audiens.',
          Icons.forum,
        ),

        growthTask(
          'Kenali audiens',
          'Pelajari minat pengikut melalui Insights.',
          Icons.people,
        ),

        growthTask(
          'Jadwalkan konten',
          'Buat jadwal posting yang teratur.',
          Icons.calendar_month,
        ),

        const SizedBox(height: 20),

        heading(
          'GENERATOR CAPTION',
          'Buat tulisan untuk konten Instagram',
        ),

        makeCard(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: topicController,
                decoration: InputDecoration(
                  hintText: 'Masukkan topik konten',
                  filled: true,
                  fillColor: darkBg,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 13),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: createCaption,
                  style: FilledButton.styleFrom(
                    backgroundColor: cyan,
                    foregroundColor: darkBg,
                  ),
                  icon: const Icon(Icons.auto_awesome),
                  label: const Text('BUAT CAPTION'),
                ),
              ),
              const SizedBox(height: 15),
              SelectableText(
                caption,
                style: const TextStyle(
                  fontSize: 13,
                  height: 1.6,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 25),

        heading(
          'HASHTAG INDONESIA',
          'Hashtag untuk ide kontenmu',
        ),

        makeCard(
          Wrap(
            spacing: 8,
            runSpacing: 10,
            children: [
              '#Indonesia',
              '#ReelsIndonesia',
              '#KreatorIndonesia',
              '#AnakMuda',
              '#ExploreIndonesia',
              '#KontenKreator',
              '#IdeKonten',
            ].map((tag) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: cyan.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: cyan.withOpacity(0.25),
                  ),
                ),
                child: Text(
                  tag,
                  style: const TextStyle(
                    color: cyan,
                    fontSize: 11,
                  ),
                ),
              );
            }).toList(),
          ),
        ),

        const SizedBox(height: 25),

        heading(
          'CHECKLIST MINGGUAN',
          'Pantau perkembangan akun',
        ),

        makeCard(
          Column(
            children: [
              checklistItem(
                'Periksa Instagram Insights',
                task1,
                (v) => setState(() => task1 = v ?? false),
              ),
              checklistItem(
                'Catat konten terbaik',
                task2,
                (v) => setState(() => task2 = v ?? false),
              ),
              checklistItem(
                'Coba ide konten baru',
                task3,
                (v) => setState(() => task3 = v ?? false),
              ),
              checklistItem(
                'Evaluasi komentar audiens',
                task4,
                (v) => setState(() => task4 = v ?? false),
              ),
            ],
          ),
        ),

        const SizedBox(height: 25),

        const Center(
          child: Text(
            'INDO FOLLOWERS • INDONESIA',
            style: TextStyle(
              color: cyan,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
        ),

        const SizedBox(height: 10),

        const Text(
          'Aplikasi pendukung pertumbuhan organik. '
          'Tidak menggunakan bot atau menjamin '
          'followers permanen.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white38,
            fontSize: 10,
            height: 1.5,
          ),
        ),

        const SizedBox(height: 20),
      ],
    );
  }

  Widget toolsPage() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'TOOLS KREATOR',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Alat bantu konten Instagram.',
          style: TextStyle(color: Colors.white54),
        ),
        const SizedBox(height: 22),
        growthTask(
          'Generator Caption',
          'Buat caption di halaman Beranda.',
          Icons.edit_note,
        ),
        growthTask(
          'Kumpulan Hashtag',
          'Temukan ide hashtag Indonesia.',
          Icons.tag,
        ),
        growthTask(
          'Checklist Kreator',
          'Pantau rutinitas mingguan.',
          Icons.check_circle_outline,
        ),
      ],
    );
  }

  Widget profilePage() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Icon(
          Icons.account_circle,
          size: 90,
          color: cyan,
        ),
        const SizedBox(height: 15),
        const Center(
          child: Text(
            'PROFIL KREATOR',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 20),
        makeCard(
          Column(
            children: [
              const Text(
                'Username Instagram',
                style: TextStyle(color: Colors.white54),
              ),
              const SizedBox(height: 8),
              Text(
                usernameController.text.isEmpty
                    ? 'Belum diisi'
                    : '@${usernameController.text.replaceAll('@', '')}',
                style: const TextStyle(
                  color: cyan,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        const Text(
          'INDO FOLLOWERS',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: cyan,
            letterSpacing: 2,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      dashboard(),
      toolsPage(),
      profilePage(),
    ];

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF070B18),
              Color(0xFF10182B),
              Color(0xFF070B18),
            ],
          ),
        ),
        child: SafeArea(
          child: IndexedStack(
            index: currentPage,
            children: pages,
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF10182B),
        indicatorColor: cyan.withOpacity(0.18),
        selectedIndex: currentPage,
        onDestinationSelected: (index) {
          setState(() {
            currentPage = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.auto_awesome_outlined),
            label: 'Tools',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

