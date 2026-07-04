import 'package:get/get.dart';
import '../model/snackModel.dart';

class SnackController extends GetxController {
  var snackList = list.obs;

  var snackQty = <String, RxInt>{}.obs;

  @override
  void onInit() {
    super.onInit();
    for (var snack in snackList) {
      snackQty[snack.name] = 0.obs;
    }
  }

  // Increase quantity
  void increaseQty(Snackmodel snack) {
    snackQty[snack.name]?.value++;
  }

  // Decrease quantity
  void decreaseQty(Snackmodel snack) {
    if (snackQty[snack.name]?.value != null &&
        snackQty[snack.name]!.value > 0) {
      snackQty[snack.name]!.value--;
    }
  }

  // Total quantity
  int get totalQty => snackQty.values.fold(0, (sum, item) => sum + item.value);

  // Total price
  double get totalPrice => snackList.fold(0, (sum, snack) {
    final qty = snackQty[snack.name]?.value ?? 0;
    return sum + (snack.price * qty);
  });

  void clearQty() {
    for (var key in snackQty.keys) {
      snackQty[key]!.value = 0;
    }
  }
}
