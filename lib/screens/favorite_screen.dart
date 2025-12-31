import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorite_provider.dart';
import '../data/dua_data.dart';
import 'dua_detail_screen.dart';

class FavoriteScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final favoriteProvider = Provider.of<FavoriteProvider>(context);
    final textColor = Theme.of(context).textTheme.bodyLarge!.color;

    final favoriteDuas = duaList
        .where((dua) => favoriteProvider.favorites.contains(dua.title))
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text('Favorite Duas')),
      body: favoriteDuas.isEmpty
          ? Center(child: Text('No favorite duas yet', style: TextStyle(color: textColor)))
          : ListView.builder(
        itemCount: favoriteDuas.length,
        itemBuilder: (context, index) {
          final dua = favoriteDuas[index];
          return Card(
            color: Theme.of(context).cardColor,
            margin: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
            child: ListTile(
              title: Text(dua.title, style: TextStyle(color: textColor)),
              trailing: Icon(Icons.arrow_forward_ios, color: textColor),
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
