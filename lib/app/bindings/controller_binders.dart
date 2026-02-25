import 'package:get/get.dart';

import '../../core/network/network_client.dart';
import '../../features/auth/ui/controllers/auth_controller.dart';
import '../../features/home/ui/controllers/home_controller.dart';
import '../../features/main_nav/ui/controllers/main_nav_controller.dart';
import '../../features/profile/ui/controllers/profile_controller.dart';

/// Registers all controllers using GetX dependency injection.
///

/// - Feature controllers use [Get.lazyPut] with fenix:true so they are
///   created on first use and automatically recreated after disposal.
class ControllerBinders extends Bindings {
  @override
  void dependencies() {
    Get.put<NetworkClient>(
      NetworkClient(
        onUnAuthorize: () => Get.offAllNamed('/login'),
        commonHeaders: {'Content-Type': 'application/json'},
      ),
      permanent: true,
    );

    // Auth - always available
    Get.put<AuthController>(AuthController(), permanent: true);

    // Feature controllers - created when first accessed, recreated if disposed
    Get.lazyPut(() => MainNavController(), fenix: true);
    Get.lazyPut(() => HomeController(), fenix: true);
    Get.lazyPut(() => ProfileController(), fenix: true);
  }
}
