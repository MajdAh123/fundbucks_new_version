import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:fundbucks/app/utils/colors.dart';
import 'package:fundbucks/generated/fonts.gen.dart';
import 'package:get/get.dart';

// ------------------------ AnimatedImagePosition ------------------------

class AnimatedImagePosition extends StatefulWidget {
  final String imagePath;
  final double targetTop;
  final Duration duration;
  final bool animateFromTop; // true = top, false = bottom
  final EdgeInsets padding;
  final double width;
  final void Function()? onTap;
  final bool isCS;
  const AnimatedImagePosition({
    required this.imagePath,
    required this.targetTop,
    this.duration = const Duration(milliseconds: 800),
    this.animateFromTop = true,
    this.padding = const EdgeInsets.all(20.0),
    required this.width,
    this.onTap,
    this.isCS = false,
    Key? key,
  }) : super(key: key);

  @override
  State<AnimatedImagePosition> createState() => _AnimatedImagePositionState();
}

class _AnimatedImagePositionState extends State<AnimatedImagePosition> {
  late double _topPosition;
  Timer? _kickoff;

  @override
  void initState() {
    super.initState();
    _topPosition = widget.animateFromTop ? -200 : 1000;

    // Schedule the start of the animation, but make it cancellable
    _kickoff = Timer(const Duration(milliseconds: 300), () {
      if (!mounted) return;
      setState(() => _topPosition = widget.targetTop);
    });
  }

  @override
  void dispose() {
    _kickoff?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedPositioned(
      duration: widget.duration,
      curve: Curves.easeOut,
      top: _topPosition,
      left: 0,
      right: 0,
      child: Padding(
        padding: widget.padding,
        child: Container(
          padding: widget.padding,
          decoration: BoxDecoration(
              color: ThemeController.to.getIsDarkMode
                  ? containerColorDarkTheme
                  : containerColorLightTheme,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: !ThemeController.to.getIsDarkMode
                      ? Colors.black.withOpacity(0.3)
                      : Colors.grey.withOpacity(0.6),
                  spreadRadius: 1,
                  blurRadius: 5,
                  offset: Offset(0, 3), // changes position of shadow
                ),
              ]),
          height: 140,
          child: InkWell(
            onTap: widget.onTap,
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30.r,
                  backgroundColor:widget.isCS?mainColor.withOpacity(.2): widget.animateFromTop
                      ? Colors.green[100]
                      :Colors.yellow[100],
                  child: Center(
                      child: Image.asset(
                    widget.imagePath,
                    width: 30.w,
                    height: 30.h,
                    // color: widget.isCS?mainColor: widget.animateFromTop
                    //   ? Colors.green
                    //   :Colors.yellow,
                  )),
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.isCS
                                        ? "reports_tickets".tr
                                        : !widget.animateFromTop
                                            ? "withdraw".tr
                                            : "deposit".tr,
                                    style: TextStyle(
                                       fontFamily: Get.locale?.languageCode
                                                    .compareTo('ar') ==
                                                0
                                            ? FontFamily.tajawal
                                            : FontFamily.inter,
                                        fontSize: 19,
                                        fontWeight: FontWeight.w700,
                                        color: ThemeController.to.getIsDarkMode
                                            ? Colors.white
                                            : Colors.black),
                                    textAlign: TextAlign.start,
                                  ),
                                  Text(
                                    widget.isCS
                                        ? "support_desc".tr
                                        : !widget.animateFromTop
                                            ? "Withdraw_desc_1"
                                                .tr
                                            : "Deposit_desc_1"
                                                .tr,
                                    style: TextStyle(
                                        fontSize: 13,
                                         fontFamily: Get.locale?.languageCode
                                                    .compareTo('ar') ==
                                                0
                                            ? FontFamily.tajawal
                                            : FontFamily.inter,
                                        fontWeight: FontWeight.w500,
                                        color: ThemeController.to.getIsDarkMode
                                            ? Colors.white
                                            : Colors.black),
                                    textAlign: Get.locale?.languageCode
                                                .compareTo('ar') ==
                                            0
                                        ? TextAlign.start
                                        : TextAlign.left,
                                  ),
                                ],
                              ),
                            ),
                            // SizedBox(
                            //   width: 80.w,
                            //   child: Icon(
                            //     widget.animateFromTop
                            //         ? Icons.keyboard_double_arrow_down_outlined
                            //         : Icons.keyboard_double_arrow_up_outlined,
                            //     color: Colors.white,
                            //     size: 30.sp,
                            //   ),
                            // ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: mainColor,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ------------------ AnimatedImagePositionContactUs ---------------------

// class AnimatedImagePositionContactUs extends StatefulWidget {
//   final String imagePath;
//   final double targetTop;
//   final Duration duration;
//   final bool animateFromTop; // true = top, false = bottom
//   final EdgeInsets padding;
//   final double width;
//   final void Function()? onTap;
//   const AnimatedImagePositionContactUs({
//     required this.imagePath,
//     required this.targetTop,
//     this.duration = const Duration(milliseconds: 800),
//     this.animateFromTop = true,
//     this.padding = const EdgeInsets.all(20.0),
//     required this.width,
//     this.onTap,
//     Key? key,
//   }) : super(key: key);

//   @override
//   State<AnimatedImagePositionContactUs> createState() =>
//       _AnimatedImagePositionContactUsState();
// }

// class _AnimatedImagePositionContactUsState
//     extends State<AnimatedImagePositionContactUs> {
//   late double _topPosition;
//   Timer? _kickoff;

//   @override
//   void initState() {
//     super.initState();
//     _topPosition = widget.animateFromTop ? -200 : 1000;

//     _kickoff = Timer(const Duration(milliseconds: 300), () {
//       if (!mounted) return;
//       setState(() => _topPosition = widget.targetTop);
//     });
//   }

//   @override
//   void dispose() {
//     _kickoff?.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AnimatedPositioned(
//       duration: widget.duration,
//       curve: Curves.easeOut,
//       top: _topPosition,
//       left: 0,
//       right: 0,
//       child: Padding(
//         padding: widget.padding,
//         child: Container(
//           decoration: BoxDecoration(
//             color: Colors.green[300],
//             borderRadius: BorderRadius.circular(30),
//           ),
//           height: 180,
//           child: Stack(
//             children: [
//               Positioned(
//                 right: 10,
//                 child: Image.asset(
//                   widget.imagePath,
//                   height: 170,
//                   color: Colors.green,
//                 ),
//               ),
//               Positioned.fill(
//                 child: InkWell(
//                   onTap: widget.onTap,
//                   child: Padding(
//                     padding: const EdgeInsets.all(12.0),
//                     child: Row(
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Text(
//                                 "reports_tickets".tr,
//                                 style: const TextStyle(
//                                     fontSize: 19,
//                                     fontWeight: FontWeight.w700,
//                                     color: Colors.white),
//                                 textAlign:
//                                     Get.locale?.languageCode.compareTo('ar') ==
//                                             0
//                                         ? TextAlign.start
//                                         : TextAlign.left,
//                               ),
//                               Text(
//                                 "support_desc".tr,
//                                 style: const TextStyle(
//                                     fontSize: 11,
//                                     fontWeight: FontWeight.w500,
//                                     color: Colors.white),
//                                 textAlign:
//                                     Get.locale?.languageCode.compareTo('ar') ==
//                                             0
//                                         ? TextAlign.start
//                                         : TextAlign.left,
//                               ),
//                             ],
//                           ),
//                         ),
//                         SizedBox(
//                           width: 80.w,
//                           child: Icon(
//                             Get.locale?.languageCode.compareTo('ar') == 0
//                                 ? Icons.keyboard_double_arrow_left_outlined
//                                 : Icons.keyboard_double_arrow_right_outlined,
//                             color: Colors.white,
//                             size: 30.sp,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
