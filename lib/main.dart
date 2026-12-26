import 'package:flutter/material.dart';

void main() => runApp(const IndoFollowersApp());

const bg = Color(0xFF070B18);
const panel = Color(0xFF111A30);
const cyan = Color(0xFF42E8F5);
const violet = Color(0xFF9B7BFF);

class IndoFollowersApp extends StatelessWidget {
  const IndoFollowersApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'INDO FOLLOWERS',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(primary: cyan, secondary: violet),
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
  final captionTopic = TextEditingController(text: 'Kegiatan sehari-hari');
  int selected = 0;
  String caption = 'Bagikan momen terbaikmu hari ini! ✨\\n\\nApa kegiatan serumu hari ini?';
  final tags = const ['#Indonesia', '#KontenKreator', '#KreatorIndonesia',
    '#AnakMuda', '#ReelsIndonesia', '#ExploreIndonesia', '#IdeKonten'];

  void makeCaption() {
    final topic = captionTopic.text.trim().isEmpty ? 'aktivitas hari ini' : captionTopic.text.trim();
    setState(() => caption = 'Cerita kecil tentang $topic 🇮🇩\\n\\n'
      'Setiap hari selalu ada hal baru untuk dibagikan. Kalau kamu suka konten seperti ini, '
      'tulis pendapatmu di komentar ya!\\n\\n#Indonesia #KreatorIndonesia #ReelsIndonesia');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(children: [
        Positioned(top: -110, right: -80, child: glow(250, cyan.withOpacity(.12))),
        Positioned(bottom: 80, left: -120, child: glow(260, violet.withOpacity(.13))),
        SafeArea(child: CustomScrollView(slivers: [
          SliverPadding(padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
            sliver: SliverList(delegate: SliverChildListDelegate([
              Row(children: [
                Container(width: 44, height: 44,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    gradient: const LinearGradient(colors: [cyan, violet])),
                  child: const Icon(Icons.hub_rounded, color: bg, size: 27)),
                const SizedBox(width: 12),
                const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('INDO FOLLOWERS', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.4, fontSize: 17)),
                  Text('ORGANIC GROWTH STUDIO', style: TextStyle(color: cyan, fontSize: 9, letterSpacing: 2)),
                ])),
                const Icon(Icons.notifications_none_rounded, color: Colors.white70),
              ]),
              const SizedBox(height: 28),
              const Text('TUMBUH BERSAMA\\nKOMUNITAS INDONESIA', style: TextStyle(fontSize: 27, height: 1.12, fontWeight: FontWeight.w900)),
              const SizedBox(height: 8),
              const Text('Bangun audiens nyata lewat konten yang menarik.', style: TextStyle(color: Colors.white60)),
              const SizedBox(height: 22),
              neonCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Row(children: [Icon(Icons.person_search_rounded, color: cyan), SizedBox(width: 8),
                  Text('PROFIL INSTAGRAM', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1))]),
                const SizedBox(height: 14),
                TextField(controller: username, decoration: inputDecoration('@username Instagram')),
                const SizedBox(height: 10),
                const Text('Aplikasi ini tidak meminta password atau kode login Instagram.', style: TextStyle(color: Colors.white54, fontSize: 11)),
              ])),
              const SizedBox(height: 15),
              Row(children: [
                Expanded(child: statCard('BIAYA', 'Rp0', Icons.savings_outlined, cyan)),
                const SizedBox(width: 12),
                Expanded(child: statCard('METODE', 'Organik', Icons.eco_outlined, violet)),
              ]),
              const SizedBox(height: 22),
              sectionTitle('PUSAT PERTUMBUHAN', 'Misi sederhana, hasil konsisten'),
              const SizedBox(height: 12),
              taskTile(Icons.video_camera_back_rounded, 'Buat Reels singkat', 'Tampilkan satu ide dalam 15–30 detik', 'IDE KONTEN'),
              taskTile(Icons.forum_outlined, 'Bangun percakapan', 'Balas komentar dengan ramah dan relevan', 'KOMUNITAS'),
              taskTile(Icons.calendar_month_rounded, 'Jadwalkan konsisten', 'Pilih jadwal yang realistis untukmu', 'KONSISTENSI'),
              const SizedBox(height: 22),
              sectionTitle('GENERATOR CAPTION', 'Ide tulisan untuk kontenmu'),
              const SizedBox(height: 12),
              neonCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                TextField(controller: captionTopic, decoration: inputDecoration('Topik konten')),
                const SizedBox(height: 12),
                SizedBox(width: double.infinity, child: FilledButton.icon(
                  style: FilledButton.styleFrom(backgroundColor: cyan, foregroundColor: bg),
                  onPressed: makeCaption, icon: const Icon(Icons.auto_awesome), label: const Text('BUAT CAPTION'))),
                const SizedBox(height: 12),
                SelectableText(caption, style: const TextStyle(height: 1.5, color: Colors.white.withOpacity(.9))),
                Align(alignment: Alignment.centerRight, child: TextButton.icon(
                  onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Pilih dan salin caption di atas.'))),
                  icon: const Icon(Icons.copy_rounded), label: const Text('SALIN MANUAL'))),
              ])),
              const SizedBox(height: 22),
              sectionTitle('HASHTAG INDONESIA', 'Pilih yang sesuai dengan isi konten'),
              const SizedBox(height: 12),
              neonCard(child: Wrap(spacing: 8, runSpacing: 8, children: tags.map((t) =>
                Container(padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
                  decoration: BoxDecoration(color: cyan.withOpacity(.09), borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: cyan.withOpacity(.25))),
                  child: Text(t, style: const TextStyle(color: cyan, fontSize: 12)))).toList())),
              const SizedBox(height: 22),
              sectionTitle('PANTAU PERKEMBANGAN', 'Catat angka dari Insights secara manual'),
              const SizedBox(height: 12),
              neonCard(child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [Icon(Icons.insights_rounded, color: violet), SizedBox(width: 8), Text('CHECKLIST MINGGUAN', style: TextStyle(fontWeight: FontWeight.bold))]),
                SizedBox(height: 12),
                CheckLine('Periksa jangkauan dan interaksi di Instagram Insights'),
                CheckLine('Catat konten dengan performa terbaik'),
                CheckLine('Uji satu format konten baru'),
                CheckLine('Evaluasi komentar dan kebutuhan audiens'),
              ])),
              const SizedBox(height: 20),
              const Center(child: Text('BUKAN LAYANAN JUAL / BOT FOLLOWERS', style: TextStyle(color: cyan, fontSize: 10, letterSpacing: 1.1, fontWeight: FontWeight.bold))),
              const SizedBox(height: 6),
              const Center(child: Text('Followers asli tidak bisa dijamin permanen. Hindari bot, spam, dan layanan yang meminta password.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white38, fontSize: 10))),
            ]))),
        ])),
      ]),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF0D1427),
        indicatorColor: cyan.withOpacity(.16),
        selectedIndex: selected,
        onDestinationSelected: (v) => setState(() => selected = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard_outlined), selectedIcon: Icon(Icons.dashboard), label: 'Beranda'),
          NavigationDestination(icon: Icon(Icons.auto_awesome_outlined), label: 'Tools'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profil'),
        ],
      ),
    );
  }
}

Widget glow(double size, Color color) => Container(width: size, height: size,
  decoration: BoxDecoration(shape: BoxShape.circle, boxShadow: [BoxShadow(color: color, blurRadius: 100, spreadRadius: 35)]));

Widget neonCard({required Widget child}) => Container(
  padding: const EdgeInsets.all(16),
  decoration: BoxDecoration(color: panel.withOpacity(.92), borderRadius: BorderRadius.circular(20),
    border: Border.all(color: cyan.withOpacity(.20)),
    boxShadow: [BoxShadow(color: cyan.withOpacity(.05), blurRadius: 22, spreadRadius: 1)]),
  child: child);

InputDecoration inputDecoration(String hint) => InputDecoration(
  hintText: hint, filled: true, fillColor: const Color(0xFF080F20),
  contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
  border: OutlineInputBorder(borderRadius: BorderRadius.circular(13), borderSide: BorderSide(color: Colors.white.withOpacity(.1))),
  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(13), borderSide: BorderSide(color: Colors.white.withOpacity(.1))),
);

Widget statCard(String label, String value, IconData icon, Color color) => neonCard(child: Column(
  crossAxisAlignment: CrossAxisAlignment.start, children: [
    Icon(icon, color: color), const SizedBox(height: 10),
    Text(value, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 21)),
    Text(label, style: const TextStyle(color: Colors.white54, fontSize: 10, letterSpacing: 1.2)),
  ]));

Widget sectionTitle(String title, String subtitle) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
  Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900, letterSpacing: .8)),
  const SizedBox(height: 3), Text(subtitle, style: const TextStyle(color: Colors.white54, fontSize: 11)),
]);

Widget taskTile(IconData icon, String title, String subtitle, String tag) => Padding(
  padding: const EdgeInsets.only(bottom: 9),
  child: neonCard(child: Row(children: [
    Container(width: 42, height: 42, decoration: BoxDecoration(color: violet.withOpacity(.13), borderRadius: BorderRadius.circular(13)),
      child: Icon(icon, color: violet)),
    const SizedBox(width: 12),
    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 3), Text(subtitle, style: const TextStyle(color: Colors.white54, fontSize: 11)),
    ])),
    Text(tag, style: const TextStyle(color: cyan, fontSize: 8, fontWeight: FontWeight.bold)),
  ])));

class CheckLine extends StatefulWidget {
  final String text;
  const CheckLine(this.text, {super.key});
  @override
  State<CheckLine> createState() => _CheckLineState();
}
class _CheckLineState extends State<CheckLine> {
  bool checked = false;
  @override
  Widget build(BuildContext context) => CheckboxListTile(
    value: checked, onChanged: (v) => setState(() => checked = v ?? false),
    dense: true, contentPadding: EdgeInsets.zero, activeColor: cyan,
    title: Text(widget.text, style: const TextStyle(fontSize: 12, color: Colors.white70)),
    controlAffinity: ListTileControlAffinity.leading,
  );
}
