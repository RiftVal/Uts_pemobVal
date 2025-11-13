import 'package:flutter/material.dart';

class CuacaFragment extends StatefulWidget {
  const CuacaFragment({super.key});

  @override
  State<CuacaFragment> createState() => _CuacaFragmentState();
}

class _CuacaFragmentState extends State<CuacaFragment>
    with SingleTickerProviderStateMixin {
  String lokasi = "Bandung, Indonesia";
  String kondisi = "Cerah";
  String suhu = "30°C";
  String kelembapan = "68%";
  String tekanan = "1012 hPa";
  String kecepatanAngin = "12 km/h";

  late AnimationController _controller;
  late Animation<double> _fadeIn;
  late Animation<Offset> _slideUp;

  final List<Map<String, String>> prakiraan = [
    {"hari": "Senin", "kondisi": "Cerah", "suhu": "31°C"},
    {"hari": "Selasa", "kondisi": "Mendung", "suhu": "28°C"},
    {"hari": "Rabu", "kondisi": "Hujan", "suhu": "26°C"},
    {"hari": "Kamis", "kondisi": "Cerah", "suhu": "30°C"},
    {"hari": "Jumat", "kondisi": "Cerah", "suhu": "32°C"},
    {"hari": "Sabtu", "kondisi": "Hujan", "suhu": "25°C"},
    {"hari": "Minggu", "kondisi": "Mendung", "suhu": "27°C"},
  ];

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _fadeIn = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _slideUp =
        Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero).animate(_fadeIn);
    _controller.forward();
  }

  Map<String, dynamic> getCuacaTheme() {
    switch (kondisi) {
      case "Cerah":
        return {
          "gradient": [const Color(0xFFFBC687), const Color(0xFFFFF4E0)],
          "ikon": Icons.wb_sunny_rounded,
          "warnaIkon": Colors.orangeAccent,
          "deskripsi": "Langit cerah dan bersinar ☀️",
        };
      case "Mendung":
        return {
          "gradient": [Colors.grey.shade500, Colors.grey.shade200],
          "ikon": Icons.cloud_rounded,
          "warnaIkon": Colors.grey.shade800,
          "deskripsi": "Langit mendung ☁️",
        };
      case "Hujan":
        return {
          "gradient": [Colors.blueGrey.shade600, Colors.blueGrey.shade200],
          "ikon": Icons.water_drop_rounded,
          "warnaIkon": Colors.lightBlueAccent,
          "deskripsi": "Hujan turun dengan lembut 🌧️",
        };
      default:
        return {};
    }
  }

  @override
  Widget build(BuildContext context) {
    final data = getCuacaTheme();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: data["gradient"],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeIn,
            child: SlideTransition(
              position: _slideUp,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 26),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Lokasi
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.location_on_rounded, color: Colors.white),
                        const SizedBox(width: 6),
                        Text(
                          lokasi,
                          style: const TextStyle(
                            fontSize: 20,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    // Kartu kondisi cuaca utama
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.95),
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 10,
                            offset: Offset(2, 4),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(data["ikon"], color: data["warnaIkon"], size: 95),
                          const SizedBox(height: 10),
                          Text(
                            suhu,
                            style: const TextStyle(
                              fontSize: 52,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          Text(
                            kondisi,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            data["deskripsi"],
                            style: const TextStyle(
                              fontSize: 15,
                              color: Colors.black54,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _InfoItem(icon: Icons.air_rounded, label: kecepatanAngin),
                              _InfoItem(icon: Icons.water_drop_rounded, label: kelembapan),
                              _InfoItem(icon: Icons.thermostat_rounded, label: tekanan),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 35),

                    const Text(
                      "Prakiraan Mingguan",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Daftar prakiraan ke bawah
                    ListView.builder(
                      itemCount: prakiraan.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final p = prakiraan[index];
                        final icon = p["kondisi"] == "Cerah"
                            ? Icons.wb_sunny_rounded
                            : p["kondisi"] == "Mendung"
                                ? Icons.cloud_rounded
                                : Icons.water_drop_rounded;
                        final warna = p["kondisi"] == "Cerah"
                            ? Colors.orangeAccent
                            : p["kondisi"] == "Mendung"
                                ? Colors.grey
                                : Colors.lightBlueAccent;

                        return Container(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.95),
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 6,
                                offset: Offset(1, 3),
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Icon(icon, color: warna, size: 32),
                                  const SizedBox(width: 16),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        p["hari"]!,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                          color: Colors.black87,
                                        ),
                                      ),
                                      Text(
                                        p["kondisi"]!,
                                        style: const TextStyle(
                                          fontSize: 13,
                                          color: Colors.black54,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Text(
                                p["suhu"]!,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 40),
                    Text(
                      "Cuaca Harian by Val App ☀️",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.deepOrangeAccent, size: 26),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 14, color: Colors.black87),
        ),
      ],
    );
  }
}
