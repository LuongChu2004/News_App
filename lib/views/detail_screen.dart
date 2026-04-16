import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/article.dart';
import '../viewmodels/article_viewmodel.dart';

class DetailScreen extends StatelessWidget {
  final Article article;

  DetailScreen({required this.article});

  @override
  Widget build(BuildContext context) {
    var vm = Provider.of<ArticleViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Chi tiết')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              'https://picsum.photos/400/200?random=${article.id}',
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(article.title,
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold)),
                  SizedBox(height: 10),
                  Text(article.body),
                  SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () {
                      vm.toggleFavorite(article);
                    },
                    icon: Icon(Icons.favorite),
                    label: Text(vm.isFavorite(article)
                        ? 'Bỏ yêu thích'
                        : 'Yêu thích'),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}