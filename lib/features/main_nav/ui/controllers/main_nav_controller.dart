import 'package:get/get.dart';

/// Controller for the bottom navigation bar.
/// Tracks which tab (Home / Profile) is currently selected.
class MainNavController extends GetxController {
  final RxInt currentIndex = 0.obs;

  void changeIndex(int index) {
    currentIndex.value = index;
  }
}
