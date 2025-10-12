// import 'package:get/get.dart';

// class NavigationController extends GetxController {
//   var currentPage = 0.obs;
//   // var currentPageIndex = RxInt(0);

//   void goToPage(int page) {
//     currentPage.value = page;
//   }
// }

import 'package:get/get.dart';

class NavigationController extends GetxController {
  var currentPage = 0.obs;

  void goToPage(int page) {
    currentPage.value = page;
  }
}
