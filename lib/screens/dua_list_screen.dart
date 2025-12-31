import 'package:flutter/material.dart';
import '../data/dua_data.dart';
import 'dua_detail_screen.dart';

class DuaListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).textTheme.bodyLarge!.color;

    return Scaffold(
      appBar: AppBar(title: Text('Dua List')),
      body: ListView.builder(
        itemCount: duaList.length,
        itemBuilder: (context, index) {
          final dua = duaList[index];
          return Card(
            color: Theme.of(context).cardColor,
            margin: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
            child: ListTile(
              title: Text(dua.title, style: TextStyle(color: Colors.black)),
              trailing: Icon(Icons.arrow_forward_ios, color: Colors.green),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DuaDetailScreen(dua: dua),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
