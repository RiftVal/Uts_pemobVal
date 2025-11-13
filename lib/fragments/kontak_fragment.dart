import 'package:flutter/material.dart';

class KontakFragment extends StatelessWidget {
  final List<Map<String, String>> contacts = [
    {"name": "Alya Rahma", "phone": "+628123456701"},
    {"name": "Budi Santoso", "phone": "+628123456702"},
    {"name": "Citra Dewi", "phone": "+628123456703"},
    {"name": "Dika Saputra", "phone": "+628123456704"},
    {"name": "Eka Pratama", "phone": "+628123456705"},
    {"name": "Fira Lestari", "phone": "+628123456706"},
    {"name": "Gilang Ramadhan", "phone": "+628123456707"},
    {"name": "Hana Amelia", "phone": "+628123456708"},
    {"name": "Indra Wijaya", "phone": "+628123456709"},
    {"name": "Joko Susanto", "phone": "+628123456710"},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.all(12),
      itemCount: contacts.length,
      itemBuilder: (context, i) {
        final c = contacts[i];
        return Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 3,
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.indigo.shade100,
              child: Icon(Icons.person, color: Colors.indigo),
            ),
            title: Text(c['name']!),
            subtitle: Text(c['phone']!),
            trailing: IconButton(icon: Icon(Icons.phone), onPressed: () {}),
          ),
        );
      },
    );
  }
}
