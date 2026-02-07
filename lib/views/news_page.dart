import 'package:flutter/material.dart';
import 'package:news_application/viewsmodels/news_viewsmodels.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NewsProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlue,
        title: Text("News App"),
      ),
      body: provider.isLoading
          ? Container(
              color: Colors.black.withOpacity(0.2),
              child: Center(child: CircularProgressIndicator()),
            )
          : ListView.builder(
              itemCount: provider.news.length,
              itemBuilder: (context, index) {
                final newf = provider.news[index];

                return Card(
                  margin: EdgeInsets.all(10),
                  child: ListTile(leading: Image.network(newf.imageUrl,
                  width: 50,
                  height: 50,
                  ),
                  title: Text(newf.title),
                  subtitle: Text(newf.author),
                  ),
                );
              },
            ),
    );
  }
}
