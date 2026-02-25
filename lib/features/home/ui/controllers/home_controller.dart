import 'package:get/get.dart';

import '../../../../core/network/network_client.dart';
import '../../../../core/urls/api_urls.dart';
import '../../data/models/product_model.dart';

/// Controller for the Home screen.
/// Fetches all products from FakeStore API and filters by category for each tab.
class HomeController extends GetxController {
  final NetworkClient _networkClient = Get.find<NetworkClient>();

  /// Loading state for showing progress indicator.
  final RxBool isLoading = false.obs;

  /// All products from the API.
  final RxList<ProductModel> allProducts = <ProductModel>[].obs;

  /// Products filtered by "electronics" category.
  final RxList<ProductModel> electronicsProducts = <ProductModel>[].obs;

  /// Products filtered by "jewelery" category.
  final RxList<ProductModel> jeweleryProducts = <ProductModel>[].obs;

  /// Currently selected tab index.
  final RxInt currentTabIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    fetchAllProducts();
  }

  /// Fetches all products from FakeStore API and splits them by category.
  Future<void> fetchAllProducts() async {
    isLoading.value = true;

    final response = await _networkClient.getRequest(ApiUrls.products);

    if (response.isSuccess) {
      final List<dynamic> data = response.responseData;
      final products =
          data.map((json) => ProductModel.fromJson(json)).toList();

      allProducts.assignAll(products);

      // Filter by category for each tab
      electronicsProducts.assignAll(
        products.where((p) => p.category == 'electronics').toList(),
      );
      jeweleryProducts.assignAll(
        products.where((p) => p.category == 'jewelery').toList(),
      );
    }

    isLoading.value = false;
  }

  /// Pull-to-refresh handler. Re-fetches all products.
  Future<void> onRefresh() async {
    await fetchAllProducts();
  }

  /// Returns the product list for the given tab index.
  /// Tab 0 = All, Tab 1 = Electronics, Tab 2 = Jewelery
  List<ProductModel> getProductsForTab(int tabIndex) {
    switch (tabIndex) {
      case 0:
        return allProducts;
      case 1:
        return electronicsProducts;
      case 2:
        return jeweleryProducts;
      default:
        return allProducts;
    }
  }
}
