import "package:aleeva/fashion_item.dart";
import "package:aleeva/item_card.dart";
import "package:aleeva/search_page.dart";
import "package:aleeva/theme_app.dart";
import "package:flutter/material.dart";

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var keyword = "";

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        return Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              child: Center(
                child: SizedBox(
                  width: constraints.maxWidth > 1024 ? 1024 : double.infinity,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Explore in Aleeva", style: textTitle),
                        SizedBox(height: 13.0),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                decoration: InputDecoration(
                                  hintText: "Search . . .",
                                  filled: true,
                                  fillColor: lightGreyColor,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 20.0,
                                    vertical: 16.0,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                                onChanged: (val) {
                                  setState(() {
                                    keyword = val;
                                  });
                                },
                              ),
                            ),
                            SizedBox(width: 8),
                            IconButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) {
                                      return SearchPage(keyword: keyword);
                                    },
                                  ),
                                );
                              },
                              icon: Icon(
                                Icons.search,
                                color: whiteColor,
                                size: 38.0,
                              ),
                              style: IconButton.styleFrom(
                                backgroundColor: lightBrownColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                padding: EdgeInsets.all(8),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 30),
                        Image.asset(
                          "images/jumbotron.png",
                          width: double.infinity,
                        ),
                        SizedBox(height: 30),
                        Text("Get fashion you need", style: textTitle),
                        SizedBox(height: 18),
                        GridView.count(
                          crossAxisCount: constraints.maxWidth >= 900 ? 4 : 2,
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
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
