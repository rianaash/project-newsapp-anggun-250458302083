import 'package:flutter/material.dart';
import 'package:news_appgetx/main.dart';
import 'package:news_appgetx/models/article.dart';

class ArticleDetailPage extends StatelessWidget {
  const ArticleDetailPage({super.key, required this.article});

  final Article article;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail artikel $(article.title)"), style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w800,
        ),
        actions: [
          Padding(padding: EdgeInsets.all(8),
          child: IconButton(onPressed: () {}, icon: Icon(Icons.bookmark),
          tooltip: 'Bookmark',
          ),
          )
        ],
      ),
      body: SafeArea(child: 
      ListView(
        padding: EdgeInsetsGeometry.fromLTRB(20, 12, 20, 28),
        children: [
          Container(
            height: 190,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LinearGradient(colors: <Color>[
                MainApp.navy,
                MainApp.beige
              ],
              begin: Alignment.topLeft,
              end: AlignmentGeometry.bottomRight),
            ),
child: Align(
            alignment: Alignment.bottomLeft,
            child: Padding(padding: EdgeInsets.all(18),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: MainApp.navy.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: MainApp.beige.withValues(alpha: 0.25)),
              ),
              child: Text(article.category, style: TextStyle(fontSize: 12, color: Colors.black, fontWeight: FontWeight.w800),),
            ),),
          ),
        ),
        SizedBox(height: 16,),
        Text(article.title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
        SizedBox(height: 10,),
        Row(
          children: [
          Icon(Icons.verified_rounded, color: MainApp.navy.withValues(alpha: 0.7),
          size: 18,),
          Expanded(child: Text('${article.source} . ${article.time}',style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: MainApp.navy.withValues(alpha: 0.7),
          ),
          )
          )
          ],
        )
      ],
      ),
      ),
    );
  }
}
