import 'package:aleeva/detail_page.dart';
import 'package:aleeva/fashion_item.dart';
import 'package:aleeva/theme_app.dart';
import 'package:flutter/material.dart';

class ItemCard extends StatelessWidget {
  final FashionItem unit;

  ItemCard({Key? key, required this.unit}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return DetailPage(fashion: unit);
            },
          ),
        );
      },
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Image.network(
                    unit.pictureUrl,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: Container(
                      width: double.infinity,
                      color: Colors.black54,
                      padding: const EdgeInsets.all(12),
                      child: Text(unit.name, style: textLabelCard),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
