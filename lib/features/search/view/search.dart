import 'package:flutter/material.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';
import 'package:pn_fl_foody_user/widget/column_builder.dart';

abstract class SearchViewCallBacks {
  void onBackTap();
  void onClearTap();
  void onCloseTap(int index);
  void onChanged(String input);
  void onSubmitted(String input);
}

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return const SearchScreen();
  }
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _Searchfeaturestate();
}

class _Searchfeaturestate extends State<SearchScreen>
    implements SearchViewCallBacks {
  final recentTransactionList = [
    "Bread Pizza",
    "Chicken Scampi Pasta",
    "Mix Tea",
    "Lava Cake",
    "Cheese Burger"
  ];

  final recommendedList = [
    {
      "image": "assets/home/restaurant-3.png",
      "title": "Bar 61 Restaurant",
      "isRestaurant": true,
    },
    {
      "image": "assets/food/food3.png",
      "title": "Chocolate Lava Cake",
      "isRestaurant": false,
    },
    {
      "image": "assets/food/food8.png",
      "title": "Seven Cheese Pizza",
      "isRestaurant": false,
    },
    {
      "image": "assets/home/restaurant-5.png",
      "title": "La Fountain",
      "isRestaurant": true,
    }
  ];

  @override
  void initState() {
    super.initState();
    // TODO: implement initState
  }

  @override
  void onBackTap() => Navigator.pop(context);

  @override
  void onClearTap() => setState(() => recentTransactionList.clear());

  @override
  void onCloseTap(int index) =>
      setState(() => recentTransactionList.removeAt(index));

  @override
  void onChanged(String input) {
    // TODO: implement onChanged
  }

  @override
  void onSubmitted(String input) {
    // TODO: implement onSubmitted
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: whiteColor,
        centerTitle: false,
        leading: IconButton(
          onPressed: onBackTap,
          icon: const Icon(
            Icons.west,
            color: blackColor,
          ),
        ),
      ),
      body: Column(
        children: [
          searchField(),
          recommended(),
        ],
      ),
    );
  }

  Widget recommended() {
    return Expanded(
      child: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
            fixPadding * 2.0, fixPadding, fixPadding * 2.0, fixPadding * 1.25),
        children: [
          recentTransactionList.isEmpty
              ? const SizedBox()
              : recentSearchesListContent(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Recommended",
                style: bold16Black,
              ),
              heightBox(fixPadding * 0.75),
              ColumnBuilder(
                itemBuilder: (context, index) {
                  final recommendedData = recommendedList[index];
                  return InkWell(
                    onTap: () {
                      recommendedData['isRestaurant'] == true
                      // TODO add argument
                          ? Navigator.pushNamed(context, '/restaurantDetail')
                          : Navigator.pushNamed(context, '/foodDetail');
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: fixPadding * 0.75),
                      child: Row(
                        children: [
                          Container(
                            height: 50.0,
                            width: 50.0,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10.0),
                              image: DecorationImage(
                                image: AssetImage(
                                  recommendedData['image'].toString(),
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          widthSpace,
                          Expanded(
                            child: Text(
                              recommendedData['title'].toString(),
                              style: medium16Black,
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                },
                itemCount: recommendedList.length,
              )
            ],
          )
        ],
      ),
    );
  }

  recentSearchesListContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                "Recent Searches",
                style: bold16Black,
              ),
            ),
            widthSpace,
            InkWell(
              onTap: onClearTap,
              child: const Text(
                "Clear all",
                style: bold12Primary,
              ),
            )
          ],
        ),
        heightBox(fixPadding * 0.75),
        ColumnBuilder(
          itemCount: recentTransactionList.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: fixPadding * 0.75),
              child: Row(
                children: [
                  const Icon(
                    Icons.history,
                    color: greyColor,
                    size: 22.0,
                  ),
                  widthSpace,
                  Expanded(
                    child: Text(
                      recentTransactionList[index].toString(),
                      style: medium16Grey,
                    ),
                  ),
                  widthSpace,
                  InkWell(
                    onTap: () => onCloseTap(index),
                    child: const Icon(
                      Icons.close,
                      color: greyColor,
                      size: 22.0,
                    ),
                  )
                ],
              ),
            );
          },
        ),
        heightBox(fixPadding * 1.25)
      ],
    );
  }

  searchField() {
    return Container(
      margin: const EdgeInsets.fromLTRB(
          fixPadding * 2.0, fixPadding / 2, fixPadding * 2.0, fixPadding),
      width: double.maxFinite,
      decoration: BoxDecoration(
        color: recColor,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: TextField(
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        cursorColor: primaryColor,
        style: semibold16Black33,
        decoration: const InputDecoration(
          isDense: true,
          border: InputBorder.none,
          hintText: "Search your cravings...",
          hintStyle: semibold16Grey,
          prefixIconConstraints: BoxConstraints(
            maxHeight: 45.0,
            minWidth: 45.0,
          ),
          prefixIcon: Icon(Icons.search, size: 24.0),
          contentPadding: EdgeInsets.symmetric(
            vertical: fixPadding * 1.1,
            horizontal: fixPadding,
          ),
        ),
      ),
    );
  }
}
