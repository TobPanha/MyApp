import 'package:get/get.dart';
import 'package:myapp/DB/memberDB.dart';

class MembershipController extends GetxController {
  // Reactive map to store purchased memberships
  var purchased = <String, bool>{}.obs;

  @override
  void onInit() {
    super.onInit();
    loadPurchased();
  }

  Future<void> loadPurchased() async {
    final data = await MemberDB.getMemberships();
    for (var item in data) {
      purchased[item['type']] = true;
    }
  }

  void markPurchased(String type) {
    purchased[type] = true;
  }

  bool isPurchased(String type) => purchased[type] == true;
}
