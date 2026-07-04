

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/Controller/Category_controller.dart';
import 'package:myapp/UI/Home/other/See_all_page.dart';
import 'package:myapp/UI/Home/other/banner_widget.dart';
import 'package:myapp/UI/Home/other/gridview_widget.dart';
import 'package:myapp/UI/Home/other/profile_widget.dart';

class Homepage extends StatelessWidget {
  Homepage({super.key});

  final categories = ['All', 'Comedy', 'cartoon', 'Action', 'Drama'];
  final CategoryController categoryController = Get.put(CategoryController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                ProfileWidget(),
                SizedBox(height: 15),
                BannerWidget(),
                SizedBox(height: 15),
                Text(
                  'Categories',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 25,
                  ),
                ),

                SizedBox(height: 15),
                Container(
                  height: 40,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: Obx(
                          () => ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  categoryController.selectedIndex.value ==
                                      index
                                  ? Colors.blue
                                  : Color(0xFF121212),
                            ),
                            onPressed: () {
                              categoryController.selectCategory(
                                index,
                                categories[index],
                              );
                            },
                            child: Text(
                              categories[index],
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 15),
                Obx(() {
                  final selected = categoryController.selectedCategory.value;
                  return Container(
                    width: double.infinity,
                    height: selected == 'All' ? 1600 : 450,
                    child: selected == 'All'
                        ? Column(
                            children: [
                              buildCategorySection(
                                'Most popular',
                                'All',
                              ),
                              SizedBox(height: 20),
                              buildCategorySection('Cartoon', 'cartoon'),
                              SizedBox(height: 20),
                              buildCategorySection('Comedy',  'Comedy'),
                              SizedBox(height: 20),
                              buildCategorySection('Action',  'Action'),
                              SizedBox(height: 20),
                              buildCategorySection('Drama',  'Drama'),
                            ],
                          )
                        : buildCategorySection(selected, selected),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget buildCategorySection(String title, dynamic category) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          
            TextButton(
              onPressed: () => Get.to(SeeAllPage()),
              child: Text(
                'All',
                style: TextStyle(
                  color: Colors.lightBlue,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            )
        ],
      ),
      SizedBox(height: 15),
      category is Rx
          ? Obx(() => GridviewWidget(categories: category.value))
          : GridviewWidget(categories: category),
    ],
  );
}
