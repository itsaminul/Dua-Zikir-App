import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/dua_model.dart';
import '../providers/favorite_provider.dart';

class DuaDetailScreen extends StatelessWidget {
  final Dua dua;

  const DuaDetailScreen({required this.dua});

  @override
  Widget build(BuildContext context) {
    final favoriteProvider = Provider.of<FavoriteProvider>(context);
    final textColor = Theme.of(context).textTheme.bodyLarge!.color;

    return Scaffold(
      appBar: AppBar(
        title: Text(dua.title),
        actions: [
          IconButton(
            icon: Icon(
              favoriteProvider.isFavorite(dua.title)
                  ? Icons.favorite
                  : Icons.favorite_border,
              color: Colors.redAccent,
            ),
            onPressed: () {
              favoriteProvider.toggleFavorite(dua.title);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                dua.arabic,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, color: textColor),
              ),
              SizedBox(height: 20),
              Text(dua.bangla, style: TextStyle(fontSize: 16, color: textColor)),
              SizedBox(height: 10),
              Text('Reference: ${dua.reference}',
                  style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }
}
