
import 'package:flutter/material.dart';

void main() {
  runApp(const IndoFollowersApp());
}

const Color bg = Color(0xFF070B18);
const Color panel = Color(0xFF111A30);
const Color cyan = Color(0xFF42E8F5);
const Color violet = Color(0xFF9B7BFF);

class IndoFollowersApp extends StatelessWidget {
  const IndoFollowersApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'INDO FOLLOWERS',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(
          primary: cyan,
          secondary: violet,
        ),
        useMaterial3: true,
      ),
      home: const DashboardPage(),
    );
  }
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final username = TextEditingController();
  final topic = TextEditingController(
    text: 'Kegiatan sehari-hari',
  );

  int selected = 0;

  String caption =
      'Bagikan momen terbaikmu hari ini! ✨';

  final hashtags = [
    '#Indonesia',
    '#KontenKreator',
    '#KreatorIndonesia',
    '#AnakMuda',
    '#ReelsIndonesia',
    '#ExploreIndonesia',
    '#IdeKonten',
  ];

  void generateCaption() {
    final subject = topic.text.trim().isEmpty
        ? 'aktivitas hari ini'
        : topic.text.trim();

    setState(() {
      caption =
          'Cerita kecil tentang $subject 🇮🇩\n\n'
          'Setiap hari selalu ada hal baru untuk dibagikan. '
          'Kalau kamu suka konten seperti ini, '
          'tulis pendapatmu di komentar ya!\n\n'
          '#Indonesia #KreatorIndonesia #ReelsIndonesia';
    });
  }

  @override
  void dispose() {
    username.dispose();
    topic.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: -100,
            right: -100,
            child: glow(250, cyan.withOpacity(0.12)),
          ),
          Positioned(
            bottom: 100,
            left: -100,
            child: glow(250, violet.withOpacity(0.13)),
          ),
          SafeArea(
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.all(20),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      Row(
                        children: [
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(15),
                              gradient:
                                  const LinearGradient(
                                colors: [cyan, violet],
                              ),
                            ),
                            child: const Icon(
                              Icons.hub_rounded,
                              color: bg,
                              size: 28,
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'INDO FOLLOWERS',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 1.4,
                                    fontSize: 17,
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
                            color: Colors.white70,
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),

                      const Text(
                        'TUMBUH BERSAMA\nKOMUNITAS INDONESIA',
                        style: TextStyle(
                          fontSize: 27,
                          height: 1.2,
                          fontWeight: FontWeight.w900,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        'Bangun audiens nyata lewat konten menarik.',
                        style: TextStyle(color: Colors.white60),
                      ),

                      const SizedBox(height: 22),

                      neonCard(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            const Row(
                              children: [
                                Icon(
                                  Icons.person_search,
                                  color: cyan,
                                ),
                                SizedBox(width: 8),
                                Text(
                                  'PROFIL INSTAGRAM',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            TextField(
                              controller: username,
                              decoration: inputDecoration(
                                '@username Instagram',
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'Tidak membutuhkan password Instagram.',
                              style: TextStyle(
                                color: Colors.white54,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 15),

                      Row(
                        children: [
                          Expanded(
                            child: statCard(
                              'BIAYA',
                              'Rp0',
                              Icons.savings_outlined,
                              cyan,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: statCard(
                              'METODE',
                              'Organik',
                              Icons.eco_outlined,
                              violet,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 25),

                      sectionTitle(
                        'PUSAT PERTUMBUHAN',
                        'Misi sederhana, hasil konsisten',
                      ),

                      const SizedBox(height: 12),

                      taskTile(
                        Icons.video_camera_back,
                        'Buat Reels singkat',
                        'Tampilkan satu ide dalam 15–30 detik',
                        'IDE KONTEN',
                      ),

                      taskTile(
                        Icons.forum_outlined,
                        'Bangun percakapan',
                        'Balas komentar dengan ramah',
                        'KOMUNITAS',
                      ),

                      taskTile(
                        Icons.calendar_month,
                        'Jadwalkan konten',
                        'Pilih jadwal yang realistis',
                        'KONSISTENSI',
                      ),

                      const SizedBox(height: 25),

                      sectionTitle(
                        'GENERATOR CAPTION',
                        'Buat ide tulisan untuk kontenmu',
                      ),

                      const SizedBox(height: 12),

                      neonCard(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            TextField(
                              controller: topic,
                              decoration: inputDecoration(
                                'Topik konten',
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              child: FilledButton.icon(
                                style: FilledButton.styleFrom(
                                  backgroundColor: cyan,
                                  foregroundColor: bg,
                                ),
                                onPressed: generateCaption,
                                icon: const Icon(
                                  Icons.auto_awesome,
                                ),
                                label: const Text(
                                  'BUAT CAPTION',
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            SelectableText(
                              caption,
                              style: TextStyle(
                                height: 1.5,
                                color: Colors.white.withOpacity(0.9),
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Kamu bisa memilih dan menyalin teks di atas.',
                              style: TextStyle(
                                color: Colors.white54,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      sectionTitle(
                        'HASHTAG INDONESIA',
                        'Gunakan hashtag yang relevan',
                      ),

                      const SizedBox(height: 12),

                      neonCard(
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: hashtags.map((tag) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 11,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: cyan.withOpacity(0.09),
                                borderRadius:
                                    BorderRadius.circular(20),
                                border: Border.all(
                                  color: cyan.withOpacity(0.25),
                                ),
                              ),
                              child: Text(
                                tag,
                                style: const TextStyle(
                                  color: cyan,
                                  fontSize: 12,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),

                      const SizedBox(height: 25),

                      sectionTitle(
                        'PANTAU PERKEMBANGAN',
                        'Checklist evaluasi mingguan',
                      ),

                      const SizedBox(height: 12),

                      neonCard(
                        child: Column(
                          children: const [
                            CheckLine(
                              'Periksa Instagram Insights',
                            ),
                            CheckLine(
                              'Catat konten terbaik',
                            ),
                            CheckLine(
                              'Coba format konten baru',
                            ),
                            CheckLine(
                              'Evaluasi komentar audiens',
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

                      const SizedBox(height: 8),

                      const Text(
                        'Bukan layanan bot followers. '
                        'Pertumbuhan organik tidak menjamin '
                        'jumlah followers atau sifat permanen.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white38,
                          fontSize: 10,
                        ),
                      ),

                      const SizedBox(height: 20),
                    ]),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF0D1427),
        indicatorColor: cyan.withOpacity(0.16),
        selectedIndex: selected,
        onDestinationSelected: (value) {
          setState(() {
            selected = value;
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

Widget glow(double size, Color color) {
  return Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      boxShadow: [
        BoxShadow(
          color: color,
          blurRadius: 100,
          spreadRadius: 35,
        ),
      ],
    ),
  );
}

Widget neonCard({required Widget child}) {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: panel.withOpacity(0.92),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(
        color: cyan.withOpacity(0.20),
      ),
      boxShadow: [
        BoxShadow(
          color: cyan.withOpacity(0.05),
          blurRadius: 22,
          spreadRadius: 1,
        ),
      ],
    ),
    child: child,
  );
}

InputDecoration inputDecoration(String hint) {
  return InputDecoration(
    hintText: hint,
    filled: true,
    fillColor: const Color(0xFF080F20),
    contentPadding: const EdgeInsets.symmetric(
      horizontal: 14,
      vertical: 14,
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(13),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(13),
      borderSide: BorderSide(
        color: Colors.white.withOpacity(0.1),
      ),
    ),
  );
}

Widget statCard(
  String label,
  String value,
  IconData icon,
  Color color,
) {
  return neonCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: color),
        const SizedBox(height: 10),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 21,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white54,
            fontSize: 10,
            letterSpacing: 1.2,
          ),
        ),
      ],
    ),
  );
}

Widget sectionTitle(String title, String subtitle) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w900,
          letterSpacing: 0.8,
        ),
      ),
      const SizedBox(height: 3),
      Text(
        subtitle,
        style: const TextStyle(
          color: Colors.white54,
          fontSize: 11,
        ),
      ),
    ],
  );
}

Widget taskTile(
  IconData icon,
  String title,
  String subtitle,
  String tag,
) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 9),
    child: neonCard(
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: violet.withOpacity(0.13),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(icon, color: violet),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.white54,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          Text(
            tag,
            style: const TextStyle(
              color: cyan,
              fontSize: 8,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    ),
  );
}

class CheckLine extends StatefulWidget {
  final String text;

  const CheckLine(this.text, {super.key});

  @override
  State<CheckLine> createState() => _CheckLineState();
}

class _CheckLineState extends State<CheckLine> {
  bool checked = false;

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      value: checked,
      onChanged: (value) {
        setState(() {
          checked = value ?? false;
        });
      },
      dense: true,
      contentPadding: EdgeIns
