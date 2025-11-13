import 'package:flutter/material.dart';
import '../fragments/biodata_fragment.dart';
import '../fragments/kontak_fragment.dart';
import '../fragments/kalkulator_fragment.dart';
import '../fragments/cuaca_fragment.dart';
import '../fragments/berita_fragment.dart';

class DashboardPage extends StatefulWidget {
  @override
  _DashboardPageState createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _index = 0;

  final List<Widget> _pages = [
    BiodataFragment(),
    KontakFragment(),
    KalkulatorFragment(),
    CuacaFragment(),
    BeritaFragment(),
  ];

  final List<String> _titles = [
    "Biodata",
    "Kontak",
    "Kalkulator",
    "Cuaca",
    "Berita"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_index],
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 3,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
                colors: [Color(0xFF3F51B5), Color(0xFF64B5F6)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight),
          ),
        ),
      ),
      body: AnimatedSwitcher(
        duration: Duration(milliseconds: 400),
        child: _pages[_index],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF3F51B5), Color(0xFF64B5F6)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: NavigationBarTheme(
          data: NavigationBarThemeData(
            indicatorColor: Colors.white.withOpacity(0.3),
            labelTextStyle:
                MaterialStateProperty.all(TextStyle(color: Colors.white)),
          ),
          child: NavigationBar(
            height: 70,
            selectedIndex: _index,
            backgroundColor: Colors.transparent,
            onDestinationSelected: (i) => setState(() => _index = i),
            destinations: const [
              NavigationDestination(
                  icon: Icon(Icons.person, color: Colors.white),
                  label: "Biodata"),
              NavigationDestination(
                  icon: Icon(Icons.contacts, color: Colors.white),
                  label: "Kontak"),
              NavigationDestination(
                  icon: Icon(Icons.calculate, color: Colors.white),
                  label: "Kalkulator"),
              NavigationDestination(
                  icon: Icon(Icons.cloud, color: Colors.white),
                  label: "Cuaca"),
              NavigationDestination(
                  icon: Icon(Icons.article, color: Colors.white),
                  label: "Berita"),
            ],
          ),
        ),
      ),
    );
  }
}
