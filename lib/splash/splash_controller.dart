
import 'package:get/get.dart';
import '../routes+bottom_bar/routes.dart';
import '../splash/native_service/secure_storage.dart';
import '../notification_service.dart'; // إضافة الاستيراد

class SplashController extends GetxController {
  late SecureStorage storage;

  @override
  void onInit() async {
    print("HomeController initialized");
    storage = SecureStorage();
    await checkToken();
    super.onInit();
  }

  Future<void> checkToken() async {
    String? token = await storage.read('token');
    Future.delayed(
      const Duration(seconds: 5),
          () async {
        if (token != null) {
          print(token);
          // await NotificationService.initialize(Get.context!); // تهيئة NotificationService بعد تسجيل الدخول
          Get.offNamed(AppPage.bottom_bar);
        } else {
          Get.offAllNamed('/logIn');
          print('there is no token');
        }
      },
    );
  }
}
