import 'package:aleeva/fashion_item.dart';
import 'package:aleeva/item_card.dart';
import 'package:aleeva/theme_app.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';

class DetailPage extends StatefulWidget {
  final FashionItem fashion;
  const DetailPage({Key? key, required this.fashion}) : super(key: key);

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late String activeImage;

  @override
  void initState() {
    super.initState();
    activeImage = widget.fashion.pictureUrl;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          return SingleChildScrollView(
            child: Center(
              child: SizedBox(
                width: constraints.maxWidth <= 720
                    ? double.infinity
                    : (constraints.maxWidth >= 1024 ? 1024 : 720),
                child: constraints.maxWidth > 720
                    ? Padding(
                        padding: const EdgeInsets.symmetric(vertical: 70),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(20),
                                      child: Image.network(
                                        activeImage,
                                        width: 350,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    SizedBox(height: 16),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: widget.fashion.imageUrl.map((
                                        item,
                                      ) {
                                        return InkWell(
                                          onTap: () {
                                            setState(() {
                                              activeImage = item;
                                            });
                                          },
                                          child: Padding(
                                            padding:
                                                EdgeInsetsGeometry.symmetric(
                                                  horizontal: 5,
                                                ),
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                              child: Image.network(
                                                item,
                                                width: 70,
                                              ),
                                            ),
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ],
                                ),
                                SizedBox(width: 50),
                                Flexible(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          IconButton(
                                            onPressed: () {
                                              Navigator.pop(context);
                                            },
                                            icon: Icon(
                                              Icons.arrow_back,
                                              color: brownColor,
                                              size: 32.0,
                                            ),
                                          ),
                                          IconButton(
                                            onPressed: () async {
                                              final box =
                                                  context.findRenderObject()
                                                      as RenderBox?;
                                              String urlShare =
                                                  widget.fashion.url;

                                              await Share.share(
                                                "Get the fashion you're looking for right away. Click $urlShare",
                                                sharePositionOrigin:
                                                    box!.localToGlobal(
                                                      Offset.zero,
                                                    ) &
                                                    box.size,
                                              );
                                            },
                                            icon: Icon(
                                              Icons.share,
                                              color: brownColor,
                                              size: 24.0,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 12),
                                      Text(
                                        widget.fashion.name,
                                        style: titleDetail,
                                        softWrap: true,
                                        overflow: TextOverflow.visible,
                                      ),
                                      SizedBox(height: 16),
                                      Text(
                                        widget.fashion.description,
                                        style: textBody,
                                      ),
                                      SizedBox(height: 30),
                                      ElevatedButton(
                                        onPressed: () =>
                                            _openUrl(widget.fashion.url),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: brownColor,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 16,
                                            horizontal: 50,
                                          ),
                                        ),
                                        child: Text(
                                          "Get It Now",
                                          style: textButtonStyle,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 70),
                            Text("Recomendation for you", style: textTitle),
                            SizedBox(height: 20),
                            GridView.count(
                              crossAxisCount: constraints.maxWidth > 1024
                                  ? 4
                                  : 3,
                              mainAxisSpacing: 12,
                              crossAxisSpacing: 12,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              children: fashionItemList.map((item) {
                                return ItemCard(unit: item);
                              }).toList(),
                            ),
                          ],
                        ),
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            width: double.infinity,
                            child: Stack(
                              children: [
                                Image.network(
                                  activeImage,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                                Positioned(
                                  bottom: 20,
                                  right: 20,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 16,
                                    ),
                                    decoration: BoxDecoration(
                                      color: whiteColor,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: widget.fashion.imageUrl.map((
                                        item,
                                      ) {
                                        return InkWell(
                                          onTap: () {
                                            setState(() {
                                              activeImage = item;
                                            });
                                          },
                                          child: Padding(
                                            padding:
                                                EdgeInsetsGeometry.symmetric(
                                                  vertical: 4,
                                                ),
                                            child: Image.network(
                                              item,
                                              width: 50,
                                            ),
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  top: 60,
                                  left: 12,
                                  right: 12,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      IconButton(
                                        onPressed: () {
                                          Navigator.pop(context);
                                        },
                                        icon: Icon(
                                          Icons.arrow_back,
                                          color: whiteColor,
                                          size: 24.0,
                                        ),
                                        style: IconButton.styleFrom(
                                          backgroundColor: Colors.black
                                              .withAlpha(30),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              30,
                                            ),
                                          ),
                                          padding: EdgeInsets.all(8),
                                        ),
                                      ),
                                      IconButton(
                                        onPressed: () async {
                                          final box =
                                              context.findRenderObject()
                                                  as RenderBox?;
                                          String urlShare = widget.fashion.url;

                                          await Share.share(
                                            "Get the fashion you're looking for right away. Click $urlShare",
                                            sharePositionOrigin:
                                                box!.localToGlobal(
                                                  Offset.zero,
                                                ) &
                                                box.size,
                                          );
                                        },
                                        icon: Icon(
                                          Icons.share,
                                          color: whiteColor,
                                          size: 24.0,
                                        ),
                                        style: IconButton.styleFrom(
                                          backgroundColor: Colors.black
                                              .withAlpha(30),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              30,
                                            ),
                                          ),
                                          padding: EdgeInsets.all(8),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(widget.fashion.name, style: titleDetail),
                                SizedBox(height: 16),
                                Text(
                                  widget.fashion.description,
                                  style: textBody,
                                ),
                                SizedBox(height: 40),
                                Text("Recomendation for you", style: textTitle),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 300,
                            child: ListView(
                              scrollDirection: Axis.horizontal,
                              children: fashionItemList.map((item) {
                                return Container(
                                  width: 270,
                                  padding: const EdgeInsets.all(8),
                                  child: ItemCard(unit: item),
                                );
                              }).toList(),
                            ),
                          ),
                          SizedBox(height: 100),
                        ],
                      ),
              ),
            ),
          );
        },
      ),

      bottomNavigationBar: MediaQuery.of(context).size.width <= 720
          ? Padding(
              padding: const EdgeInsets.all(20),
              child: ElevatedButton(
                onPressed: () => _openUrl(widget.fashion.url),
                style: ElevatedButton.styleFrom(
                  backgroundColor: brownColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text("Get It Now", style: textButtonStyle),
              ),
            )
          : null,
    );
  }

  Future<void> _openUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception("Failed to open url: $urlString");
    }
  }
}
