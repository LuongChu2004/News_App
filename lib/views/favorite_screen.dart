import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/article_viewmodel.dart';
import 'detail_screen.dart';

class FavoriteScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var vm = Provider.of<ArticleViewModel>(context);

    return vm.favorites.isEmpty
        ? Center(child: Text('Chưa có bài yêu thích'))
        : ListView.builder(
      itemCount: vm.favorites.length,
      itemBuilder: (context, index) {
        var article = vm.favorites[index];

        return ListTile(
          title: Text(article.title),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    DetailScreen(article: article),
              ),
            );
          },
        );
      },
    );
  }
}