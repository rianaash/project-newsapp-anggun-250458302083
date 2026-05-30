import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:news_appgetx/main.dart';
import 'package:news_appgetx/models/article.dart';

class ArticleGridCard extends StatelessWidget {
  const ArticleGridCard({super.key, required this.article, required this.onTap});
  final Article article;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Ink(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: MainApp.navy.withValues(alpha: 0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 92,
              width: double.infinity,
              decoration: BoxDecoration(
                color: MainApp.navy.withValues(alpha: 0.1),
              ),
              alignment: Alignment.center,
              child: Icon(
                Icons.article_rounded,
                color: MainApp.navy,
                size: 35,
              )
            ),
            SizedBox(height: 10,),
            Row(
              children: [
                Flexible(child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                  decoration: BoxDecoration(
                    color: MainApp.beige,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: MainApp.navy.withValues(alpha: 0.3))
                  ),
                  child: Text(article.title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: MainApp.navy)),
                )),
                Spacer(),
                Text(article.time, style: TextStyle(fontSize: 12, color: MainApp.navy),)
              ],
            ),
            SizedBox(height: 10,),
          ],
        ),
      ),
    );
  }
}
