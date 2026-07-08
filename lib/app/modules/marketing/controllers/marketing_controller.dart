import 'package:fundbucks/app/data/models/referral_models.dart';
import 'package:fundbucks/app/modules/home/controllers/home_controller.dart';
import 'package:fundbucks/app/modules/marketing/providers/marketing_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fundbucks/app/widgets/snack_Bar_Awesome_widget.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:intl/intl.dart' as intl;

class MarketingController extends GetxController {
 MarketingController({required this.marketingProvider});
   final MarketingProvider marketingProvider;
  final ScrollController scrollController = ScrollController();

  RxBool isLoading = false.obs;
  void setIsLoading(bool val) => isLoading.value = val;
  bool getIsLoading() => isLoading.value;

  void shareMyCode() {
    final shareText = '''
🎉 انضمّ إليّ في FundBucks!
استخدم رمز الدعوة الخاص بي: ${getRefferal().referralCode} عند التسجيل.

📲 حمّل التطبيق الآن:
Android: https://play.google.com/store/apps/details?id=com.fundbucks.app
iOS: https://apps.apple.com/app/id6449863528

———

🎉 Join me on FundBucks!
Use my referral code: ${getRefferal().referralCode} when you sign up.

📲 Download FundBucks now:
Android: https://play.google.com/store/apps/details?id=com.fundbucks.app
iOS: https://apps.apple.com/app/id6449863528
''';
Share.share(shareText, subject: 'FundBucks');
// Share.share("MAJD750");
    // Share.share(
    //     "🎉 Join me on FundBucks ! Use my referral code **${getRefferal().referralCode}** when you sign up.\n\n📲 Download FundBucks now:\nAndroid: https://play.google.com/store/apps/details?id=com.fundbucks.app\niOS: https://apps.apple.com/app/id6449863528");
  }

  void copyMyCode(
    BuildContext context,
  ) {
    Clipboard.setData(ClipboardData(text: '${getRefferal().referralCode}'));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Copied to clipboard!'.tr)),
    );
  }

  Rx<ReferralResponse>? referral =ReferralResponse().obs;
  void setReferral(ReferralResponse ref)=>referral!.value=ref;
  ReferralResponse getRefferal()=>referral!.value;
  Future<void> getReferral() async {
    setIsLoading(true);
   marketingProvider.getRefferal().then((value){

      if(value.statusCode==200){
       final ReferralResponse? _referralResponse = ReferralResponse.fromJson(value.body);
        if(_referralResponse != null){
         setReferral(_referralResponse);
       
        }
      }
  setIsLoading(false); 
      return;
    });
    
  }

  @override
  void onInit() {
    getReferral();
    // TODO: implement onInit
    super.onInit();
  }



   void sendDepositRequest() {
    if(getRefferal().currentCommission! <1000) return;
    setIsLoading(true);
    String depoTime= intl.DateFormat('yyyy-MM-dd').format(DateTime.now());
    final FormData _formData = FormData({
     
      'amount': getRefferal().currentCommission!,
      'currency': "1",
      'date':depoTime ,
      'gateway': "2",
    });
    for(var tt in _formData.fields){
      print("${tt.key}:${tt.value}");
    }

    marketingProvider.sendDepoIntoCurrentWallet(_formData).then((value) {
      setIsLoading(false);
      print("-----------------");
      print("responsesasa:${value.statusText}");
      print("responsesasa:${value.statusCode}");
      print("-----------------");


      if (value.statusCode == 200) {
        setIsLoading(false);
        SnackBarWidgetAwesome(
          'success'.tr,
          'we_recieve_your_order'.tr,
        );
        // Get.showSnackbar(GetSnackBar(
        //   title: 'success'.tr,
        //   message: 'we_recieve_your_order'.tr,
        //   duration: const Duration(seconds: defaultSnackbarDuration),
        // ));
      }
      if(value.statusCode==250){
        setIsLoading(false);
        SnackBarWidgetAwesomeError(
          'error'.tr,
          'you_have_a_pending_request'.tr,
        );
      }
    });
  }

final homeController=Get.find<HomeController>();
  void sendWithdrawRequest() {
    if(homeController.getUser()?.iban=="") return;
     if(getRefferal().currentCommission! <1000) return;
    setIsLoading(true);
    final FormData _formData = FormData({
      'amount': getRefferal().currentCommission!,
      'currency': "1",
      'bank_name': homeController.getUser()?.bankName,
      'bank_account_number': homeController.getUser()?.bankUserId,
      'bank_username': homeController.getUser()?.bankUsername,
      'iban': homeController.getUser()?.iban,
    });
    marketingProvider.sendWithdrawRequest(_formData).then((value) {
      setIsLoading(false);
      print(value.body);

      if (value.statusCode == 200) {
        // setCurrencySelect('');

        SnackBarWidgetAwesome(
          'success'.tr,
          'we_recieve_your_order'.tr,
        );
        // Get.showSnackbar(GetSnackBar(
        //   title: 'success'.tr,
        //   message: 'we_recieve_your_order'.tr,
        //   duration: const Duration(seconds: defaultSnackbarDuration),
        // ));
      }
      if(value.statusCode==250){
        setIsLoading(false);
        SnackBarWidgetAwesomeError(
          'error'.tr,
          'you_have_a_pending_request'.tr,
        );
      }
    });
  }
}
