import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class BeritaFragment extends StatelessWidget {
  final List<Map<String, String>> news = [
    {
      "title": "Teknologi AI Makin Canggih di 2025",
      "excerpt":
          "Kecerdasan buatan kini semakin diintegrasikan ke berbagai bidang, mulai dari pendidikan hingga kesehatan. Para ahli menilai, AI akan menjadi fondasi utama transformasi digital di masa depan.",
      "image": "assets/images/ai_news.jpg",
      "date": DateFormat.yMMMMd().format(DateTime.now()),
    },
    {
      "title": "Cuaca Ekstrem Melanda Beberapa Wilayah Indonesia",
      "excerpt":
          "BMKG memperingatkan masyarakat untuk waspada terhadap potensi hujan deras disertai angin kencang di sejumlah daerah. Fenomena ini diperkirakan berlangsung hingga pekan depan.",
      "image": "assets/images/weather_storm.jpg",
      "date": DateFormat.yMMMMd().format(DateTime.now().subtract(Duration(days: 1))),
    },
    {
      "title": "Mahasiswa Indonesia Raih Prestasi di Ajang Internasional",
      "excerpt":
          "Tim mahasiswa Indonesia berhasil meraih medali emas dalam kompetisi teknologi dunia berkat inovasi mereka di bidang energi terbarukan.",
      "image": "assets/images/student_award.jpg",
      "date": DateFormat.yMMMMd().format(DateTime.now().subtract(Duration(days: 3))),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.all(12),
      itemCount: news.length,
      itemBuilder: (context, i) {
        final n = news[i];
        return Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 3,
          margin: EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                n['image']!,
                width: 70,
                height: 70,
                fit: BoxFit.cover,
              ),
            ),
            title: Text(
              n['title']!,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              n['excerpt']!,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.indigo),
            onTap: () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: Text(n['title']!),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(n['image']!),
                      SizedBox(height: 10),
                      Text(n['excerpt']!),
                      SizedBox(height: 6),
                      Text("Tanggal: ${n['date']!}"),
                    ],
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text("Tutup"),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
