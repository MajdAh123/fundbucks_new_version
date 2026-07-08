import 'package:fundbucks/app/data/models/models.dart';
import 'package:fundbucks/app/modules/create_account/controllers/create_account_controller.dart';
import 'package:fundbucks/app/modules/login/controllers/login_controller.dart';
import 'package:fundbucks/app/modules/personal_information/providers/user_provider.dart';
import 'package:fundbucks/app/modules/portfolio_information/controllers/portfolio_information_controller.dart';
import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/utils.dart';
import 'package:fundbucks/app/widgets/snack_Bar_Awesome_widget.dart';
import 'package:fl_country_code_picker/fl_country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'dart:io';
import 'package:dio/dio.dart' as dio;
class PersonalInformationController extends GetxController {
  final UserPersonalProvider userProvider;

  var isLoading = false.obs;
  var agreeToTerms = false.obs;

  final globalFormKey = GlobalKey<FormState>().obs;

  final phoneNumberController = TextEditingController().obs;

  var genderSelect = ''.obs;

  final countryTextFieldController = FlCountryCodePicker(
    localize: true,
    showSearchBar: true,
    title: Container(
      margin: EdgeInsets.symmetric(vertical: 18.h, horizontal: 10.w),
      child: Text(
        'select_country'.tr,
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
    searchBarDecoration: InputDecoration(
      filled: true,
      fillColor: ThemeController.to.getIsDarkMode
          ? backgroundColorDarkTheme.withOpacity(0.7)
          : backgroundColorLightTheme,
      hintText: 'search_by_country'.tr,
      hintStyle: TextStyle(
        color: ThemeController.to.getIsDarkMode ? textFieldColor : greyColor,
      ),
    ),
  );

  final countryTextEditController = TextEditingController().obs;

  final firstnameTextEditController = TextEditingController().obs;
  final lastnameTextEditController = TextEditingController().obs;
  final emailTextEditController = TextEditingController().obs;
  final cityTextEditController = TextEditingController().obs;
  final dobTextEditController = TextEditingController().obs;
  Rx<DateTime> dobDate = DateTime.now().obs;
  var countryName = ''.obs;
  var countryCode = ''.obs;
  var countryDialCode = ''.obs;

  var errorText = ''.obs;

  PersonalInformationController({required this.userProvider});

  void setIsLoading(bool isLoading) => this.isLoading.value = isLoading;

  bool getIsLoading() => isLoading.value;

  void setAgreeToTerms(bool? value) {
    this.agreeToTerms.value = value ?? false;
    errorText.value = '';
  }

  getFormKey() => globalFormKey.value;

  void setGenderSelect(String? value) {
    genderSelect.value = value ?? '';
  }

  setDobTextEditController(String? value) {
    dobTextEditController.value.text = value ?? '';
  }

  String? getGenderSelect() =>
      genderSelect.value.isEmpty ? null : genderSelect.value;

  showCountryModal() async {
    final code = await countryTextFieldController
        .showPicker(
      context: Get.context!,
      scrollToDeviceLocale: false,
      backgroundColor: ThemeController.to.getIsDarkMode
          ? containerColorDarkTheme
          : containerColorLightTheme,
      initialSelectedLocale: 'SA',
    )
        .then((value) {
      Get.focusScope?.unfocus();
      return value;
    });
   
    if (code != null) {
      print(code.dialCode);
       if(code.dialCode =="+972"){
        SnackBarWidgetAwesomeError('Not supported'.tr, 'This country is not available.'.tr);
        return;
       }
    countryName.value = code.name;
    countryCode.value = code.code ;
    countryDialCode.value = code.dialCode ;
      // String phoneNumber = '+234 500 500 5005';
      // PhoneNumber number =
      //     await PhoneNumber.getRegionInfoFromPhoneNumber(phoneNumber);
      // String parsableNumber = number.parseNumber();
      // phoneNumberController.value.text = code.dialCode;
    }

    Get.focusScope?.unfocus();
  }

  void onContinueButtonClick() {
    print(phoneNumberController.value.text);

    if (!agreeToTerms.value) {
      errorText.value = 'must_agree_to_terms'.tr;
    }
    if (getFormKey().currentState.validate() && agreeToTerms.value) {
      errorText.value = '';
      insertUser();
      // Get.toNamed('/home');
    }
  }

  @override
  void onInit() {
    super.onInit();
    ever(countryName, (callback) {
      countryTextEditController.value.text = callback;
    });
  }

  // void insertUser() {
  //   setIsLoading(true);
  //   final createAccountController = Get.find<CreateAccountController>();
  //   final portfolioController = Get.find<PortfolioInformationController>();

  //   print("The currency is: ${portfolioController.currency.value.id}");

  //   final FormData _formData = FormData({
  //     'image': createAccountController.getFile().path.isEmpty
  //         ? null
  //         : MultipartFile(createAccountController.getFile(),
  //             filename: 'fundbucks.jpg'),
  //     'username':
  //         createAccountController.usernameTextEditingController.value.text,
  //     'password':
  //         createAccountController.passwordTextEditingController.value.text,
  //     'plan_id': portfolioController.plan.value.id,
  //     'currency_id': portfolioController.currency.value.id,
  //     'firstname': firstnameTextEditController.value.text,
  //     'lastname': lastnameTextEditController.value.text,
  //     'email': emailTextEditController.value.text,
  //     'country_code': countryCode.value,

  //     // 'birthday': dobTextEditController.value.text,
  //     'gender': genderSelect.value.compareTo('male') == 0 ? 'm' : 'f',
  //     'city': cityTextEditController.value.text,
  //     'mobile': phoneNumberController.value.text,
  //     // 'referral_code': "4444",
  //     'referral_code':
  //         createAccountController.referCodeTextEditingController.value.text,
  //     'birthday': dobTextEditController.value.text,
  //   });

  //   print('CountryCode: ${countryName.value}');
  //   final username =
  //       createAccountController.usernameTextEditingController.value.text;
  //   final password =
  //       createAccountController.passwordTextEditingController.value.text;
  //   print("+909090909090");

  //   _formData.fields.forEach((field) {
  //     print('Field: ${field.key} = ${field.value}');
  //   });
  //   print("+909090909090");
  //   userProvider.postUser(_formData).then((value) {
  //     setIsLoading(false);
  //     print(value.body);
  //     print(value.statusCode);
  //     if (value.statusCode == 200) {
  //       final baseSuccessModel = BaseSuccessModel.fromJson(value.body);
  //       print(baseSuccessModel);

  //       SnackBarWidgetAwesome(
  //         'success'.tr,
  //         'registered_successfully'.tr,
  //       );
  //       // Get.showSnackbar(GetSnackBar(
  //       //   title: 'success'.tr,
  //       //   message: 'registered_successfully'.tr,
  //       //   duration: const Duration(seconds: defaultSnackbarDuration),
  //       // ));

  //       Get.offAllNamed('/login', arguments: [username, password]);
  //       final loginController = Get.find<LoginController>();
  //       loginController.setUsernameAndPasswordTextEditing(username, password);

  //       // Timer(Duration(milliseconds: 300),
  //       //     () => Get.delete<MainPageController>());
  //     } else if (value.statusCode == 405) {
  //       final baseErrorModel = BaseErrorModel.fromJson(value.body);

  //       SnackBarWidgetAwesome(
  //         'fail'.tr,
  //         'email_already_taken'.tr,
  //       );
  //       // Get.showSnackbar(GetSnackBar(
  //       //   title: 'fail'.tr,
  //       //   message: 'email_already_taken'.tr,
  //       //   duration: const Duration(seconds: defaultSnackbarDuration),
  //       // ));
  //     } else {
  //       SnackBarWidgetAwesome(
  //         'fail'.tr,
  //         'something_happened'.tr,
  //       );
  //       // Get.showSnackbar(GetSnackBar(
  //       //   title: 'fail'.tr,
  //       //   message: 'something_happened'.tr,
  //       //   duration: const Duration(seconds: defaultSnackbarDuration),
  //       // ));
  //     }
  //   });
  // }




void insertUser() async {
  setIsLoading(true);

  final createAccountController = Get.find<CreateAccountController>();
  final portfolioController = Get.find<PortfolioInformationController>();

  print("The currency is: ${portfolioController.currency.value.id}");

  final imageFile = createAccountController.getFile();

  final dio.FormData formData = dio.FormData.fromMap({
    'image': imageFile.path.isEmpty
        ? null
        : await dio.MultipartFile.fromFile(imageFile.path, filename: 'fundbucks.jpg'),

    'username': createAccountController.usernameTextEditingController.value.text,
    'password': createAccountController.passwordTextEditingController.value.text,
    'plan_id': portfolioController.plan.value.id,
    'currency_id': portfolioController.currency.value.id,
    'firstname': firstnameTextEditController.value.text,
    'lastname': lastnameTextEditController.value.text,
    'email': emailTextEditController.value.text,
    'country_code': countryCode.value,
    'gender': genderSelect.value.compareTo('male') == 0 ? 'm' : 'f',
    'city': cityTextEditController.value.text,
    'mobile': phoneNumberController.value.text,
    'referral_code': createAccountController.referCodeTextEditingController.value.text,
    'birthday': dobTextEditController.value.text,
  });

  print('CountryCode: ${countryName.value}');
  final username = createAccountController.usernameTextEditingController.value.text;
  final password = createAccountController.passwordTextEditingController.value.text;

  print("🟡 Sending Registration Form:");
  formData.fields.forEach((field) {
    print('Field: ${field.key} = ${field.value}');
  });

  try {
    final response = await userProvider.postUser(formData);

    setIsLoading(false);
    print("✅ Status Code: ${response.statusCode}");
    print("✅ Response Data: ${response.data}");

    if (response.statusCode == 200) {
      final baseSuccessModel = BaseSuccessModel.fromJson(response.data);
      print(baseSuccessModel);

      SnackBarWidgetAwesome('success'.tr, 'registered_successfully'.tr);

      Get.offAllNamed('/login', arguments: [username, password]);

      final loginController = Get.find<LoginController>();
      loginController.setUsernameAndPasswordTextEditing(username, password);

    } else if (response.statusCode == 405) {
      SnackBarWidgetAwesome('fail'.tr, 'email_already_taken'.tr);

    } else {
      SnackBarWidgetAwesome('fail'.tr, 'something_happened'.tr);
    }
  } catch (e, s) {
    setIsLoading(false);
    print("❌ Registration failed: $e");
    print(s);
    SnackBarWidgetAwesome('fail'.tr, 'something_happened'.tr);
  }
}


  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {}
}
