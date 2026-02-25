import 'package:get/get.dart';

import '../../../../core/network/network_client.dart';
import '../../../../core/urls/api_urls.dart';
import '../../../auth/data/models/user_model.dart';

/// Controller for the Profile screen.
/// Fetches user profile data from FakeStore API.
class ProfileController extends GetxController {
  final NetworkClient _networkClient = Get.find<NetworkClient>();

  /// The current user's profile.
  final Rxn<UserModel> user = Rxn<UserModel>();

  /// Loading state.
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProfile();
  }

  /// Fetch user profile from FakeStore API.
  /// Uses user id 1 (the test user: mor_2314).
  Future<void> fetchProfile() async {
    isLoading.value = true;
    final response = await _networkClient.getRequest(ApiUrls.user(1));
    if (response.isSuccess) {
      user.value = UserModel.fromJson(response.responseData);
    }
    isLoading.value = false;
  }
}
