


import 'package:fundbucks/app/modules/marketing/controllers/marketing_controller.dart';
import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class NotUsingMarket extends GetView<MarketingController> {
  const NotUsingMarket({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: Get.width,
             padding:
              EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
          margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 5.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.r),
            color: ThemeController.to.getIsDarkMode
                ? mainColorDarkTheme
                : mainColor,
          ),
          child: Padding(
            padding:  EdgeInsets.symmetric(horizontal: 25.w,vertical: 5.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Text(
                              "total_commission".tr,
                              style: TextStyle(
                                  fontSize: 10, color: Colors.white),
                            ),
                            SizedBox(height: 5.h,),
                            Text("\$0",style: TextStyle(
                              color: ThemeController.to.getIsDarkMode?greyColor:Colors.white,
                              fontSize: 30,
                              fontWeight: FontWeight.bold
                            ),),
                             Text(
                              "no_referral_code".tr,
                              style: TextStyle(
                                  fontSize: 10, color: Colors.white),
                            ),
            ]),
          ),
        ),
        SizedBox(height: 10.h),
        
        CircleAvatar(
          radius: 40.r,
          backgroundColor: Color(0xFFD4EFFC),
          child: Icon(Icons.groups_rounded,size: 50,color: ThemeController.to.getIsDarkMode?mainColorDarkTheme:mainColor,),
        ),
        SizedBox(height: 10.h,),
        Padding(
          padding:  EdgeInsets.symmetric(horizontal: 25.w,vertical: 5.h),
          child: Text("start_marketing".tr,style: TextStyle(
            color: ThemeController.to.getIsDarkMode?Colors.white70:Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.w600
            
          ),),
        ),
    
        Padding(
          padding:  EdgeInsets.symmetric(horizontal: 25.w,),
          child: Text("share_your_referral_code".tr,style: TextStyle(
            color: greyColor,
            fontSize: 14,
            fontWeight: FontWeight.w500
            
          ),
          textAlign: TextAlign.center,
          ),
        ),
        SizedBox(height: 5.h,),
        Container(
          width: Get.width,
            margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 5.h),
            padding: EdgeInsets.symmetric(horizontal: 10.w,vertical: 2.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15.r),
              color: ThemeController.to.getIsDarkMode?containerColorDarkTheme:containerColorLightTheme,
              boxShadow: [
                BoxShadow(
                  color: ThemeController.to.getIsDarkMode?containerColorLightTheme.withOpacity(0.5):containerColorDarkTheme.withOpacity(.5),
                // spreadRadius: 1,÷
                blurRadius: 1,
                
                offset: Offset(0, 1)
                )
                                                   
              ]
            ),
            child: Column(
              children: [
                SizedBox(height: 5.h,),
                Row(
                  children: [
                    SizedBox(width: 15.w,),
                    Text("how_to_start".tr,style: TextStyle(fontWeight: FontWeight.bold),),
                  ],
                ),
                // SizedBox(height: 2.h,),
                ListTile(
                  trailing: GestureDetector(
                onTap: () => controller.copyMyCode(context),
                child: Container(
                  width: 50.w,
                  height: 35.h,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      color: ThemeController.to.getIsDarkMode
                          ? Colors.black26
                          : Colors.white24),
                  child: Center(
                      child: Icon(
                    Icons.file_copy,
                    color: ThemeController.to.getIsDarkMode
                        ? mainColorDarkTheme
                        : mainColor,
                    size: 20,
                  )),
                ),
              ),
                  leading: CircleAvatar(radius: 10,backgroundColor: ThemeController.to.getIsDarkMode?mainColorDarkTheme:mainColor,child: Center(child: Padding(
    
                    padding:  EdgeInsets.only(top: 3.r),
                    child: Text("1",style: TextStyle(fontSize: 10.sp,height: 0.1),),
                  )),),
                  title: Text("get_your_referral_code".tr,style: TextStyle(fontSize: 12.sp),),
                  subtitle: Text("${"our_referral_code_is".tr} ${controller.getRefferal().referralCode??""}",style: TextStyle(fontSize: 11.sp,color: ThemeController.to.getIsDarkMode?greyColor:greyColor),),
                ),
                Row(
                  children: [
                    SizedBox(width: 50.w,),
                    GestureDetector(
                      onTap: controller.shareMyCode,
                      child: Container(
                        // width: 130.w,
                      padding: EdgeInsets.symmetric(horizontal: 5.w,vertical: 2.h),
                      decoration: BoxDecoration(
                        border: Border.all(width: 1,color: greyColor)
                      ),
                       child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text("share_code".tr,style: TextStyle(fontSize: 10,height: 0.1),),
                          SizedBox(width: 3.w,),
                          Icon(Icons.share,size: 13,)
                        ],
                       ),
                      ),
                    ),
                  ],
                ),
                ListTile(
                  leading: CircleAvatar(radius: 10,backgroundColor: ThemeController.to.getIsDarkMode?mainColorDarkTheme:mainColor,child: Center(child: Padding(
    
                    padding:  EdgeInsets.only(top: 3.r),
                    child: Text("2",style: TextStyle(fontSize: 10.sp,height: 0.1),),
                  )),),
                  title: Text("share_with_friends".tr,style: TextStyle(fontSize: 12.sp),),
                  subtitle: Text("you_can_share_your_code".tr,style: TextStyle(fontSize: 11.sp,color: ThemeController.to.getIsDarkMode?greyColor:greyColor),),
                ),
                ListTile(
                  leading: CircleAvatar(radius: 10,backgroundColor: ThemeController.to.getIsDarkMode?mainColorDarkTheme:mainColor,child: Center(child: Padding(
    
                    padding:  EdgeInsets.only(top: 3.r),
                    child: Text("3",style: TextStyle(fontSize: 10.sp,height: 0.1),),
                  )),),
                  title: Text("collect_commission".tr,style: TextStyle(fontSize: 12.sp),),
                  subtitle: Text("get_commission_from_each_user".tr,style: TextStyle(fontSize: 11.sp,color: ThemeController.to.getIsDarkMode?greyColor:greyColor),),
                ),
              ],
            )
        ),
        SizedBox(height: 5.h,),
        Container(
          width: Get.width,
          // height: 200.h,÷
            margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 5.h),
            padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 10.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15.r),
              color: ThemeController.to.getIsDarkMode?containerColorDarkTheme:containerColorLightTheme,
              boxShadow: [
                BoxShadow(
                  color: ThemeController.to.getIsDarkMode?containerColorLightTheme.withOpacity(0.5):containerColorDarkTheme.withOpacity(.5),
                // spreadRadius: 1,÷
                blurRadius: 1,
                
                offset: Offset(0, 1)
                )
                                                   
              ]
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    SizedBox(width: 15.w,),
                    Text("program_feature".tr),
                    
                  ],
                ),
                ListTile(
                      title: Text("good_commission".tr,style: TextStyle(fontSize: 12.sp),),
                      subtitle: Text("get_good_commission".tr,style: TextStyle(color: greyColor,fontSize: 11.sp),),
                      leading: Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5.r),
                          color: successColor.withOpacity(.3)),
                      padding: EdgeInsets.all(2.r),
                      child: Icon(
                      CupertinoIcons.money_dollar_circle,
                        color: successColor,
                        size: 20,
                      ),
                    ),
                    )
              ],
            ),
        )
      ],
    );
  }
}
