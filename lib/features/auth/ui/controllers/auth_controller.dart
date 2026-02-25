import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../core/network/network_client.dart';
import '../../../../core/urls/api_urls.dart';
import '../../data/models/user_model.dart';

/// Handles authentication state: login, logout, token storage, user profile.
class AuthController extends GetxController {
  final NetworkClient _networkClient = Get.find<NetworkClient>();
  final GetStorage _storage = GetStorage();

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final Rxn<UserModel> user = Rxn<UserModel>();

  /// Read saved token from local storage.
  String? get token => _storage.read<String>('token');

  /// Check if user is logged in (token exists).
  bool get isLoggedIn => token != null;

  /// Login using FakeStore API.
  /// Returns true on success, false on failure.
  Future<bool> login(String username, String password) async {
    isLoading.value = true;
    errorMessage.value = '';

    final response = await _networkClient.postRequest(
      ApiUrls.login,
      body: {'username': username, 'password': password},
    );

    if (response.isSuccess) {
      final token = response.responseData['token'];
      _storage.write('token', token);
      isLoading.value = false;
      return true;
    } else {
      errorMessage.value = response.errorMessage ?? 'Login failed';
      isLoading.value = false;
      return false;
    }
  }

  /// Fetch user profile from FakeStore API.
  /// Uses user id 1 (the default test user: mor_2314).
  Future<void> fetchUserProfile() async {
    final response = await _networkClient.getRequest(ApiUrls.user(1));
    if (response.isSuccess) {
      user.value = UserModel.fromJson(response.responseData);
    }
  }

  /// Logout: clear token and navigate to login screen.
  void logout() {
    _storage.remove('token');
    user.value = null;
    Get.offAllNamed('/login');
  }
}
