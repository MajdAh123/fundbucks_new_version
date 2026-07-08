import 'dart:io';

import 'package:fundbucks/app/data/models/models.dart';
import 'package:fundbucks/app/modules/home/controllers/operation_controller.dart';
import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/utils.dart';
import 'package:fundbucks/app/widgets/widgets.dart';
import 'package:fundbucks/generated/generated.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:iconify_flutter/icons/ic.dart';
import 'package:timezone/standalone.dart' as tz;

import 'fb_date_time_picker_field.dart';

class DepositFormWidget extends GetView<OperationController> {
  const DepositFormWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        children: [
          SizedBox(height: 190.h),
          Container(
              padding: EdgeInsets.all(12),
            margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            decoration: BoxDecoration(
              color: ThemeController.to.getIsDarkMode
                  ? containerColorDarkTheme
                  : containerColorLightTheme,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: ThemeController.to.getIsDarkMode
                      ? Colors.white.withOpacity(0.2)
                      : Colors.black.withOpacity(0.2),
                 blurRadius: 1,
            offset: Offset(1, 2),
            
            spreadRadius: 1,
                ),
              ],
            ),
            child: Text("deposit_intro".tr),
          ),
          Container(
            padding: EdgeInsets.all(12),
            margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            decoration: BoxDecoration(
              color: ThemeController.to.getIsDarkMode
                  ? containerColorDarkTheme
                  : containerColorLightTheme,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: ThemeController.to.getIsDarkMode
                      ? Colors.white.withOpacity(0.2)
                      : Colors.black.withOpacity(0.2),
                 blurRadius: 1,
            offset: Offset(1, 2),
            
            spreadRadius: 1,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'select_payment_method'.tr,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: ThemeController.to.getIsDarkMode
                        ? unselectedBottomBarItemColorDarkTheme
                        : unselectedBottomBarItemColorLightTheme,
                  ),
                ),
                SizedBox(height: 8.h),
                ...controller
                    .getGateways()
                    .map(
                      (e) => DepositSelectGatewayItemWidget(
                        desc:   "Transfer_money_directly".tr,
                        alias: e.alias ?? e.id.toString(),
                        selected: controller.getSelectedGatewayIndex(),
                        onClick: controller.setSelectedGateway,
                        title: Get.locale?.languageCode.compareTo('ar') == 0
                            ? (e.name ?? '')
                            : (e.enName ?? ''),
                        icon: controller.getIconBasedOnGateway(e.code),
                        id: e.id!,
                      ),
                    )
                    .toList(),
                    Stack(
                      children: [
                        DepositSelectGatewayItemWidget(
                            alias: "1",
                            selected:"2",
                            desc: "credit_card_desc".tr,
                            isActive: false,
                            onClick: (String){},
                            title: "credit_card".tr,
                            
                            icon: Padding(
                              padding: const EdgeInsets.symmetric(horizontal:  8.0),
                              child: Material(
                                
                                color: Colors.grey,
                                elevation: 10,
                                borderRadius: BorderRadius.circular(20),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Icon(Icons.credit_card_outlined, size: 15,color: Colors.grey[900],),
                                )),
                            ),
                            id: 2,
                          ),
                          
                          Positioned.fill(child: Container(
                            margin: EdgeInsets.only(bottom: 8),

                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                              color:ThemeController.to.getIsDarkMode?containerColorDarkTheme.withOpacity(.7): Colors.grey.withOpacity(.6),
                          ),
                          )),
                          Positioned(
                            left:Get.locale?.languageCode.compareTo('ar') == 0? 0:null,
                            right:Get.locale?.languageCode.compareTo('ar') != 0? 0:null,
                            // child: Transform.rotate(
                            //   angle: -45 * 3.1415926535 / 180, // convert degrees to radians
                              child: Container(
                               decoration: BoxDecoration(

                                 color: Colors.amber,
                                 boxShadow: [
                                  BoxShadow(
                                    color: Colors.black26,
                                    offset: Offset(1, 3),
                                    blurRadius: 1
                                  )
                                 ],
                                 borderRadius:Get.locale?.languageCode.compareTo('ar') == 0? BorderRadius.only( topLeft:Radius.circular(8),bottomRight: Radius.circular(8)):BorderRadius.only( topRight:Radius.circular(8),bottomLeft: Radius.circular(8))
                               ),
                                width: 60,
                                // height: 20,
                                child: Center(child: Text("soon".tr)),
                              ),
                              
                            // ),
                          ),

                      ],
                    ),
              ],
            ),
          ),
          SizedBox(height: 20.h,),
           GestureDetector(
                          onTap: () =>
                              Get.toNamed('/gateway-detail', arguments: [
                            2,
                          ]),
                          child: Container(
                            margin: EdgeInsets.symmetric(horizontal: 20.w),
                            padding: EdgeInsets.symmetric(
                                horizontal: 15.w, vertical: 10.h),
                            decoration: BoxDecoration(
                              color: Color.fromARGB(255, 190, 226, 255),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: mainColor,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: ThemeController.to.getIsDarkMode
                                      ? Colors.white.withOpacity(0.2)
                                      : Colors.black.withOpacity(0.2),
                                  blurRadius: 10,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(children: [
                              Image.asset("assets/images/png/info.png",
                                  width: 35.w, height: 35.h),
                              SizedBox(width: 10.w),
                              Text(
                                "bank_details".tr,
                                style: TextStyle(
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w500,
                                  color: mainColor,
                                ),
                              ),
                            ]),
                          ),
                        ),
          // SizedBox(height: 5.h),

           SizedBox(height: 20.h),
                        Container(
                          margin: EdgeInsets.symmetric(horizontal: 20.w),
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15.r),
                              color: ThemeController.to.getIsDarkMode
                                  ? containerColorDarkTheme
                                  : containerColorLightTheme,
                              boxShadow: [
                                BoxShadow(
                                    blurRadius: 2,
                                    spreadRadius: 1,
                                    offset: Offset(0, 2),
                                    color: ThemeController.to.getIsDarkMode
                                        ? Colors.white.withOpacity(.2)
                                        : Colors.black.withOpacity(.2))
                              ]),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "transaction_details".tr,
                                style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: ThemeController.to.getIsDarkMode
                                        ? Colors.grey
                                        : Colors.black),
                                textAlign: TextAlign.start,
                              ),
                              SizedBox(
                                height: 5.h,
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child: Container(
                                      // height: 60.h,
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 10.w),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color:
                                              ThemeController.to.getIsDarkMode
                                                  ? greyColor.withOpacity(.39)
                                                  : strokeColor,
                                        ),
                                        borderRadius: BorderRadius.circular(8),
                                        color: ThemeController.to.getIsDarkMode
                                            ? containerColorDarkTheme
                                            : containerColorLightTheme,
                                      ),
                                      child: DropdownButtonHideUnderline(
                                        child: DropdownButtonFormField<String>(
                                          // value: 'gender',
                                          validator: (value) {
                                            if (value?.isEmpty ?? true) {
                                              return 'required_field'.trParams({
                                                'name': 'currency'.tr,
                                              });
                                            }
                                            return null;
                                          },
                                          value: controller
                                              .getDepositCurrencySelect(),
                                          autovalidateMode: AutovalidateMode
                                              .onUserInteraction,
                                          icon: const Icon(Icons
                                              .keyboard_arrow_down_outlined),
                                          decoration: InputDecoration(
                                            errorText: controller
                                                    .depositCurrencyError
                                                    .value
                                                    .isEmpty
                                                ? null
                                                : controller
                                                    .depositCurrencyError.value,
                                            constraints:
                                                BoxConstraints(minHeight: 48.h),

                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Colors.transparent),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Colors.transparent),
                                            ),
                                            // errorBorder: UnderlineInputBorder(
                                            //     borderSide: BorderSide(width: 0)),
                                            // focusedErrorBorder: UnderlineInputBorder(
                                            //     borderSide: BorderSide(width: 0)),
                                          ),
                                          hint: Text(
                                            'currency'.tr,
                                            style: TextStyle(
                                              fontFamily: Get
                                                          .locale?.languageCode
                                                          .compareTo('ar') ==
                                                      0
                                                  ? FontFamily.tajawal
                                                  : FontFamily.inter,
                                              fontSize: 11.sp,
                                              fontWeight: FontWeight.w500,
                                              color: ThemeController
                                                      .to.getIsDarkMode
                                                  ? unselectedBottomBarItemColorDarkTheme
                                                  : textColor,
                                            ),
                                          ),
                                          style: TextStyle(
                                            //fontFamily: FontFamily.inter,
                                            fontSize: 9.sp,
                                            fontWeight: FontWeight.w500,
                                            color: ThemeController
                                                    .to.getIsDarkMode
                                                ? unselectedBottomBarItemColorDarkTheme
                                                : textColor,
                                          ),
                                          isDense: true,
                                          isExpanded: true,
                                          items: [
                                            ...controller
                                                .getCurrencies()
                                                .map(
                                                  (Currency e) =>
                                                      DropdownMenuItem<String>(
                                                    child: Text(
                                                      Get.locale?.languageCode
                                                                  .compareTo(
                                                                      'ar') ==
                                                              0
                                                          ? e.currencyId!
                                                          : e.currencySign!,
                                                      style: TextStyle(
                                                        fontFamily: Get.locale
                                                                    ?.languageCode
                                                                    .compareTo(
                                                                        'ar') ==
                                                                0
                                                            ? FontFamily.tajawal
                                                            : FontFamily.inter,
                                                      ),
                                                    ),
                                                    value: Get.locale
                                                                ?.languageCode
                                                                .compareTo(
                                                                    'ar') ==
                                                            0
                                                        ? e.currencyId!
                                                        : e.currencySign!,
                                                  ),
                                                )
                                                .toList(),
                                          ],
                                          // onChanged: controller.setCurrencySelect,
                                          onChanged: null,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 12.h),
                                  Expanded(
                                    flex: 4,
                                    child: TextFormField(
                                      cursorColor:
                                          ThemeController.to.getIsDarkMode
                                              ? mainColorDarkTheme
                                              : mainColor,
                                      controller: controller
                                          .getDepositAmountTextEditingController(),
                                      keyboardType:
                                          const TextInputType.numberWithOptions(
                                        decimal: true,
                                        signed: false,
                                      ),
                                      inputFormatters: [
                                        DigitPersianFormatter(),
                                      ],
                                      style: TextStyle(
                                        fontSize: 13.sp,
                                        fontWeight: FontWeight.w500,
                                        color: ThemeController.to.getIsDarkMode
                                            ? unselectedBottomBarItemColorDarkTheme
                                            : unselectedBottomBarItemColorLightTheme,
                                      ),
                                      autovalidateMode:
                                          AutovalidateMode.onUserInteraction,
                                      validator: (value) {
                                        if (value?.isEmpty ?? true) {
                                          return 'required_field'.trParams({
                                            'name': 'amount'.tr,
                                          });
                                        }
                                        double? parsedValue =
                                            double.tryParse(value!);
                                        if (parsedValue == null) {
                                          return 'required_field'.trParams({
                                            'name': 'amount'.tr,
                                          });
                                        }
                                        return null;
                                      },
                                      decoration: InputDecoration(
                                        errorText: controller.depositAmountError
                                                .value.isEmpty
                                            ? null
                                            : controller
                                                .depositAmountError.value,

                                        errorMaxLines: 2,
                                        hintText: 'amount'.tr,
                                        filled: true,
                                        fillColor:
                                            ThemeController.to.getIsDarkMode
                                                ? containerColorDarkTheme
                                                : containerColorLightTheme,
                                        // fillColor: Colors.white,
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                          borderSide: BorderSide(
                                            color: strokeColor,
                                            width: 1.0,
                                          ),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                          borderSide: BorderSide(
                                            color:
                                                ThemeController.to.getIsDarkMode
                                                    ? greyColor.withOpacity(.39)
                                                    : strokeColor,
                                            width: 1.0,
                                          ),
                                        ),
                                        hintStyle: TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w500,
                                          color: ThemeController
                                                  .to.getIsDarkMode
                                              ? unselectedBottomBarItemColorDarkTheme
                                              : null,
                                        ),
                                        border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                          borderSide: BorderSide(
                                            color: strokeColor,
                                            width: 1.0,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              // SizedBox(height: 12.h),
                              // Text("please_send_in_dollars".tr,style: TextStyle(color: Colors.amber[900]),),
                              SizedBox(height: 12.h),
                              Theme(
                                data: ThemeController.to.getIsDarkMode
                                    ? ThemeData.dark(useMaterial3: true)
                                        .copyWith(
                                            colorScheme: ColorScheme.fromSeed(
                                                brightness: Brightness.dark,
                                                seedColor: Colors.blue))
                                    : ThemeData.light().copyWith(
                                        colorScheme: ColorScheme.fromSeed(
                                            seedColor: Colors.blue)),
                                child: FBDatePickerField(
                                  controller: controller
                                      .getDepositDateTextEditingController(),
                                  // initialValue: 'date here',
                                  // locale: Locale('ar'),
                                  validator: (value) {
                                    if (value?.isEmpty ?? true) {
                                      return 'required_field'.trParams({
                                        'name': 'date'.tr,
                                      });
                                    }
                                    return null;
                                  },
                                  firstDate: DateTime(2000),
                                  lastDate: DateTime(
                                    tz.TZDateTime.now(kuwaitTimezoneLocation)
                                        .year,
                                    tz.TZDateTime.now(kuwaitTimezoneLocation)
                                        .month,
                                    tz.TZDateTime.now(kuwaitTimezoneLocation)
                                        .day,
                                  ),
                                  // dateLabelText: 'date'.tr,
                                  style: TextStyle(
                                    color: ThemeController.to.getIsDarkMode
                                        ? unselectedBottomBarItemColorDarkTheme
                                        : unselectedBottomBarItemColorLightTheme,
                                  ),
                                  decoration: InputDecoration(
                                    // labelText: 'date'.tr,
                                    errorText: controller
                                            .depositDateError.value.isEmpty
                                        ? null
                                        : controller.depositDateError.value,

                                    hintText: 'date'.tr,
                                    hintStyle: TextStyle(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w500,
                                      color: ThemeController.to.getIsDarkMode
                                          ? unselectedBottomBarItemColorDarkTheme
                                          : null,
                                    ),
                                    suffixIcon: Padding(
                                      padding:
                                          marginHorizontalBasedOnLanguage(11.w),
                                      child: Iconify(
                                        Ic.twotone_date_range,
                                        size: 27,
                                        color: ThemeController.to.getIsDarkMode
                                            ? bottomBarItemColorDarkTheme
                                            : mainColor,
                                      ),
                                    ),
                                    suffixIconConstraints: BoxConstraints(
                                        maxWidth: 27.w, maxHeight: 27.h),
                                    fillColor: ThemeController.to.getIsDarkMode
                                        ? containerColorDarkTheme
                                        : containerColorLightTheme,
                                    // fillColor: Colors.white,
                                    filled: true,
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8.r),
                                      borderSide: BorderSide(
                                        color: strokeColor,
                                        width: 1.0,
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8.0),
                                      borderSide: BorderSide(
                                        color: ThemeController.to.getIsDarkMode
                                            ? greyColor.withOpacity(.39)
                                            : strokeColor,
                                        width: 1.0,
                                      ),
                                    ),
                                  ),
                                  onChanged: (val) => print(val),
                                  onSaved: (val) => print(val),
                                  // style: TextStyle(
                                  //   fontSize: 13.sp,
                                  //   fontWeight: FontWeight.w500,
                                  //   color: Colors.black,
                                  // ),
                                ),
                              )
                            ],
                          ),
                        ),
          controller.getGateways().isEmpty
              ? Container(
                  margin: EdgeInsets.only(top: 15.h, right: 20.w, left: 20.w),
                  child: Text(
                    'no_gateways_found'.tr,
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w400,
                      color: ThemeController.to.getIsDarkMode
                          ? unselectedBottomBarItemColorDarkTheme
                          : unselectedBottomBarItemColorLightTheme,
                    ),
                  ),
                )
              : controller.getSelectedGatewayIndex()?.isEmpty ?? true
                  ? SizedBox.shrink()
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (controller.getSelectedGatewayCode() == 101) ...[
                          SizedBox(height: 20.h),
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 20.w),
                            child: DottedBorder(
                              // borderType: BorderType.RRect,
                              // radius: const Radius.circular(8),
                              // padding: EdgeInsets.all(6.h),
                              // color: ThemeController.to.getIsDarkMode
                              //     ? mainColorDarkTheme
                              //     : mainColor,
                              // strokeWidth: 2.h,
                              child: InkWell(
                                onTap: controller.showImageSelection,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Container(
                                    width: 343.w,
                                    height: 159.h,
                                    child: !controller.getFilePath().isEmpty
                                        ? Stack(
                                            children: [
                                              Positioned.fill(
                                                child: Image.file(
                                                  controller.getFile(),
                                                  fit: BoxFit.contain,
                                                ),
                                              ),
                                              Positioned(
                                                  top: 0,
                                                  right: 10.w,
                                                  child: IconButton(
                                                    icon: Icon(
                                                      Icons.cancel_rounded,
                                                      color: Colors.red,
                                                    ),
                                                    onPressed: () {
                                                      controller
                                                          .setImageFilePath(
                                                              File(''));
                                                      controller
                                                          .setFilePath('');
                                                    },
                                                  ))
                                            ],
                                          )
                                        : Column(
                                            children: [
                                              // SizedBox(height: 14.h),
                                              Expanded(
                                                  flex: 2, child: SizedBox()),
                                              // Assets.images.svg.uploadIcon.svg(
                                              //   width: 20.w,
                                              //   height: 24.h,
                                              //   color: ThemeController
                                              //           .to.getIsDarkMode
                                              //       ? bottomBarItemColorDarkTheme
                                              //       : mainColor,
                                              // ),
                                              Image.asset(
                                                "assets/images/png/upload.png",
                                                width: 36.w,
                                                height: 35.h,
                                                fit: BoxFit.cover,
                                              ),
                                              Expanded(
                                                  flex: 1, child: SizedBox()),

                                              // SizedBox(height: 7.h),
                                              Text(
                                                'inform_us_text'.tr,
                                                style: TextStyle(
                                                  //fontFamily: FontFamily.inter,
                                                  fontSize: 15.sp,
                                                  fontWeight: FontWeight.w500,
                                                  color: ThemeController
                                                          .to.getIsDarkMode
                                                      ? mainColorDarkTheme
                                                      : mainColor,
                                                ),
                                                textAlign: TextAlign.center,
                                              ),
                                              Text(
                                                'upload_deposite'.tr,
                                                style: TextStyle(
                                                  //fontFamily: FontFamily.inter,
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w500,
                                                  color: ThemeController
                                                          .to.getIsDarkMode
                                                      ? mainColorDarkTheme
                                                      : mainColor,
                                                ),
                                                textAlign: TextAlign.center,
                                              ),

                                              Container(
                                                width: 200.w,
                                                margin: EdgeInsets.only(
                                                    top: 10.h, bottom: 10.h),
                                                padding: EdgeInsets.all(8),
                                                decoration: BoxDecoration(
                                                  color: ThemeController
                                                          .to.getIsDarkMode
                                                      ? mainColorDarkTheme
                                                      : mainColor,
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                  border: Border.all(
                                                    color: ThemeController
                                                            .to.getIsDarkMode
                                                        ? greyColor
                                                            .withOpacity(.39)
                                                        : strokeColor,
                                                  ),
                                                ),
                                                child: Text(
                                                  'upload_doc'.tr,
                                                  style: TextStyle(
                                                    //fontFamily: FontFamily.inter,
                                                    fontSize: 12.sp,
                                                    fontWeight: FontWeight.w500,
                                                    color: ThemeController
                                                            .to.getIsDarkMode
                                                        ? Colors.white70
                                                        : Colors.white,
                                                  ),
                                                  textAlign: TextAlign.center,
                                                ),
                                              ),
                                            ],
                                          ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                        // SizedBox(height: 20.h),
                       
                       
                        SizedBox(height: 12.h),
                        !controller.getIsErrorImage()
                            ? SizedBox.shrink()
                            : Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SizedBox(height: 15.h),
                                  Text(
                                    'attach_photo'.tr,
                                    style: TextStyle(
                                      color: Colors.red,
                                    ),
                                  ),
                                ],
                              ),
                        SizedBox(height: 20.h),
                        Container(
                          margin: EdgeInsets.only(left: 16.w, right: 15.w),
                          child: TextButton(
                            onPressed: controller.onDepositSendButtonClick,
                            style: TextButton.styleFrom(
                              minimumSize: const Size.fromHeight(50),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              // primary: mainColor,
                              backgroundColor: ThemeController.to.getIsDarkMode
                                  ? mainColorDarkTheme
                                  : mainColor,
                            ),
                            child: Text(
                              'submit_deposit'.tr,
                              style: TextStyle(
                                //fontFamily: FontFamily.inter,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
        ],
      ),
    );
  }
}
