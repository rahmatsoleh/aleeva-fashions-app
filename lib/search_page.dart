import 'package:aleeva/fashion_item.dart';
import 'package:aleeva/item_card.dart';
import 'package:aleeva/theme_app.dart';
import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  final String keyword;

  SearchPage({Key? key, required this.keyword}) : super(key: key);

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  List<FashionItem> fashions = [];
  late TextEditingController _controller;
  late String query;

  @override
  void initState() {
    super.initState();
    query = widget.keyword;
    _controller = TextEditingController(text: widget.keyword);
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<FashionItem> filtered = fashionItemList
        .where((item) => item.name.toLowerCase().contains(query.toLowerCase()))
        .toList();

    fashions = filtered;

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constrains) {
        return Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              child: Center(
                child: SizedBox(
                  width: constrains.maxWidth > 1024 ? 1024 : double.infinity,
                  child: Column(
                    children: [
                      SizedBox(height: 20),
                      Row(
                        children: [
                          IconButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            icon: Icon(
                              Icons.arrow_back,
                              color: darkColor,
                              size: 38.0,
                            ),
                          ),
                          Expanded(
                            child: TextField(
                              controller: _controller,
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
                            ),
                          ),
                          SizedBox(width: 8),
                          IconButton(
                            onPressed: () {
                              setState(() {
                                query = _controller.text;
                              });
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
                          SizedBox(width: 12),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Text("Result for:", style: textBody),
                                SizedBox(width: 8),
                                Text(query, style: textTitle),
                              ],
                            ),
                            SizedBox(height: 20),
                            fashions.isEmpty
                                ? Center(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        SizedBox(height: 70),
                                        Text(query, style: textTitle),
                                        SizedBox(width: 6),
                                        Text("not found", style: textBody),
                                      ],
                                    ),
                                  )
                                : GridView.count(
                                    crossAxisCount: constrains.maxWidth > 900
                                        ? 3
                                        : 2,
                                    mainAxisSpacing: 12,
                                    crossAxisSpacing: 12,
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    children: fashions.map((item) {
                                      return ItemCard(unit: item);
                                    }).toList(),
                                  ),
                          ],
                        ),
                      ),
                    ],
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
