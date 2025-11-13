import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../utils/constants.dart';

class BiodataFragment extends StatefulWidget {
  @override
  _BiodataFragmentState createState() => _BiodataFragmentState();
}

class _BiodataFragmentState extends State<BiodataFragment> {
  String _gender = "Pria";
  String _selectedProdi = "Teknik Informatika";
  DateTime? _selectedDate;
  final _alamatController = TextEditingController();

  final List<String> _prodi = [
    "Teknik Informatika",
    "Sistem Informasi",
    "Teknik Elektro",
    "Manajemen"
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 4,
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                Hero(
                  tag: 'profile',
                  child: CircleAvatar(
                      radius: 45, backgroundImage: AssetImage(assetProfile)),
                ),
                SizedBox(width: 16),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(namaUser,
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                  Text("NIM: $nimUser"),
                  Text("Mahasiswa Aktif"),
                ])
              ],
            ),
          ),
        ),
        SizedBox(height: 20),
        _sectionTitle("Program Studi"),
        Card(
          child: Padding(
            padding: EdgeInsets.all(8),
            child: DropdownButtonFormField(
              decoration: InputDecoration(border: InputBorder.none),
              value: _selectedProdi,
              items: _prodi
                  .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                  .toList(),
              onChanged: (v) => setState(() => _selectedProdi = v!),
            ),
          ),
        ),
        SizedBox(height: 12),
        _sectionTitle("Jenis Kelamin"),
        Card(
          child: Padding(
            padding: EdgeInsets.all(8),
            child: Row(children: [
              Radio(
                  value: "Pria",
                  groupValue: _gender,
                  onChanged: (v) => setState(() => _gender = v!)),
              Text("Pria"),
              SizedBox(width: 20),
              Radio(
                  value: "Wanita",
                  groupValue: _gender,
                  onChanged: (v) => setState(() => _gender = v!)),
              Text("Wanita"),
            ]),
          ),
        ),
        SizedBox(height: 12),
        _sectionTitle("Alamat"),
        Card(
          child: Padding(
            padding: EdgeInsets.all(8),
            child: TextField(
              controller: _alamatController,
              decoration: InputDecoration(
                  hintText: "Masukkan alamat", border: InputBorder.none),
              maxLines: 2,
            ),
          ),
        ),
        SizedBox(height: 12),
        _sectionTitle("Tanggal Lahir"),
        ElevatedButton.icon(
          icon: Icon(Icons.calendar_today),
          label: Text(_selectedDate == null
              ? "Pilih Tanggal Lahir"
              : DateFormat.yMMMMd().format(_selectedDate!)),
          onPressed: () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: DateTime.now().subtract(Duration(days: 7000)),
              firstDate: DateTime(1950),
              lastDate: DateTime.now(),
            );
            if (picked != null) setState(() => _selectedDate = picked);
          },
        ),
        SizedBox(height: 20),
        _sectionTitle("Preview"),
        ..._buildPreviewCards(),
      ],
    );
  }

  List<Widget> _buildPreviewCards() {
    return [
      _previewItem("Program Studi", _selectedProdi),
      _previewItem("Jenis Kelamin", _gender),
      _previewItem("Alamat",
          _alamatController.text.isEmpty ? '-' : _alamatController.text),
      _previewItem(
          "Tanggal Lahir",
          _selectedDate == null
              ? '-'
              : DateFormat.yMMMMd().format(_selectedDate!)),
    ];
  }

  Widget _previewItem(String title, String value) {
    return Card(
      color: Colors.indigo.shade50,
      child: ListTile(
        title: Text(title,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        subtitle: Text(value, style: TextStyle(fontSize: 16)),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(title,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
    );
  }
}
