// ignore: file_names
import 'package:get/get.dart';

class CategoryController extends GetxController {
  var selectedIndex = 0.obs;
  var selectedCategory = 'All'.obs;

  void selectCategory(int index, String category) {
    selectedIndex.value = index;
    selectedCategory.value = category;
  }
}