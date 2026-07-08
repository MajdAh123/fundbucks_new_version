import 'package:fundbucks/app/Service/push_service.dart';
import 'package:fundbucks/app/modules/home/providers/account_page_provider.dart';
import 'package:fundbucks/app/modules/home/providers/auth_provider.dart';
import 'package:fundbucks/app/modules/home/providers/contact_provider.dart';
import 'package:fundbucks/app/modules/home/providers/operation_page_provider.dart';
import 'package:fundbucks/app/modules/home/providers/report_provider.dart';
import 'package:fundbucks/app/modules/marketing/providers/marketing_provider.dart';
import 'package:get/get.dart';

import 'package:fundbucks/app/modules/home/controllers/account_controller.dart';
import 'package:fundbucks/app/modules/home/controllers/contact_controller.dart';
import 'package:fundbucks/app/modules/home/controllers/operation_controller.dart';
import 'package:fundbucks/app/modules/home/controllers/profile_controller.dart';
import 'package:fundbucks/app/modules/home/controllers/report_controller.dart';


import '../../marketing/controllers/marketing_controller.dart';
import '../../portfolio_information/providers/portfolio_provider.dart';
import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<ContactProvider>(ContactProvider());
    Get.lazyPut<ContactController>(
      () => ContactController(
        contactProvider: Get.find<ContactProvider>(),
      ),
      fenix: true,
    );

    Get.put<OperationPageProvider>(OperationPageProvider());
    Get.lazyPut<OperationController>(
      () => OperationController(
          operationPageProvider: Get.find<OperationPageProvider>()),
      fenix: true,
    );

    Get.put<ReportProvider>(ReportProvider());
    Get.lazyPut<ReportController>(
      () => ReportController(
        reportProvider: Get.find(),
      ),
      fenix: true,
    );

    Get.put<AccountPageProvider>(AccountPageProvider());
    Get.lazyPut<AccountController>(
      () => AccountController(
          accountPageProvider: Get.find<AccountPageProvider>(),
          portfolioProvider: Get.put(PortfolioProvider())),
      fenix: true,
    );

    Get.lazyPut<AuthProvider>(
      () => AuthProvider(),
    );
    Get.lazyPut<MarketingProvider>(
      () => MarketingProvider(),
    );

    Get.lazyPut<ProfileController>(
      () => ProfileController(
        authProvider: Get.find<AuthProvider>(),
      ),
      fenix: true,
    );

    Get.lazyPut<HomeController>(
      () => HomeController(
        authProvider: Get.find<AuthProvider>(),
      ),
      fenix: true,
    );
     Get.lazyPut<MarketingController>(
      ()=>MarketingController(marketingProvider: Get.find<MarketingProvider>())
     );

      Get.put(PushService());
    
  }

}
