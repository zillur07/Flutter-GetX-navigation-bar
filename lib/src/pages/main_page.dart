// import 'package:flutter/material.dart';

// import 'package:get/get.dart';
// import 'package:rafiz_navigation/src/controllers/navigation_controller.dart';
// import 'package:rafiz_navigation/src/pages/about_page.dart';
// import 'package:rafiz_navigation/src/pages/home_page.dart';
// import 'package:rafiz_navigation/src/pages/profile_page.dart';

// class MainPage extends StatelessWidget {
//   MainPage({super.key});
//   final NavigationController controller = Get.put(NavigationController());
//   // final NavigationController controller = Get.put(NavigationController());
//   // final List<Widget> pages = [HomePage(), SearchPage(), AboutPage()];
//   final List<Widget> pages = [HomePage(), AboutPage(), ProfilePage()];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Obx(() => pages[controller.currentPage.value]),
//       bottomNavigationBar: Obx(
//         () => BottomNavigationBar(
//           items: [
//             BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
//             BottomNavigationBarItem(icon: Icon(Icons.info), label: "About"),
//             BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
//           ],
//           selectedItemColor: Colors.deepOrange,
//           unselectedItemColor: Colors.grey,
//           currentIndex: controller.currentPage.value,
//           onTap: controller.goToPage,
//         ),
//       ),

//       // body: Obx(() => pages[controller.currentIndex.value]),
//       // bottomNavigationBar: Obx(
//       //   () => BottomNavigationBar(
//       //     items: [
//       //       BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
//       //       BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
//       //       BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
//       //     ],
//       //     currentIndex: controller.currentIndex.value,
//       //     onTap: controller.changePage,
//       //     selectedItemColor: Colors.deepOrange,
//       //     unselectedItemColor: Colors.grey,
//       //   ),
//       // ),
//     );
//     // return Scaffold(
//     //   body: Obx(() => pages[controller.currentIndex.value]),
//     //   bottomNavigationBar: Obx(
//     //     () => BottomNavigationBar(
//     //       currentIndex: controller.currentIndex.value,
//     //       onTap: controller.currentIndex,
//     //       selectedItemColor: Colors.deepOrange,
//     //       unselectedItemColor: Colors.grey,
//     //       items: const [
//     //         BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
//     //         BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
//     //         BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
//     //       ],
//     //     ),
//     //   ),
//     // );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bnb_flutter/bnb_flutter.dart';

import 'package:rafiz_navigation/src/controllers/navigation_controller.dart';
import 'package:rafiz_navigation/src/pages/about_page.dart';
import 'package:rafiz_navigation/src/pages/home_page.dart';
import 'package:rafiz_navigation/src/pages/profile_page.dart';

class MainPage extends StatelessWidget {
  MainPage({super.key});

  final NavigationController controller = Get.put(NavigationController());

  final List<Widget> pages = const [HomePage(), AboutPage(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.grey[100],
      body: Obx(() => pages[controller.currentPage.value]),

      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          backgroundColor: Colors.white,
          selectedItemColor: Colors.deepPurple,
          unselectedItemColor: Colors.grey,
          currentIndex: controller.currentPage.value,
          onTap: controller.goToPage,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.info_outline),
              activeIcon: Icon(Icons.info),
              label: 'About',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
