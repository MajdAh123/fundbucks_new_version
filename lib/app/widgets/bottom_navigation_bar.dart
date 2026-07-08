// ─────────────────────────────────────────────────────────────────────────────
//  REAL liquid glass bottom bar using `liquid_glass_renderer` (whynotmake.it).
//
//  Requires:  liquid_glass_renderer: ^0.2.0-dev.4   (Impeller only: iOS/Android/macOS)
//  Scaffold:  extendBody: true   (so the page renders behind the glass)
//
//  COLLAPSE-ON-SCROLL needs a reactive flag in HomeController:
//      final RxBool showLabels = true.obs;
//      bool handleScroll(ScrollNotification n) {
//        if (n.metrics.axis != Axis.vertical) return false; // ignore PageView swipes
//        if (n is UserScrollNotification) {
//          if (n.direction == ScrollDirection.reverse && showLabels.value) {
//            showLabels.value = false;            // scrolling down -> collapse
//          } else if (n.direction == ScrollDirection.forward && !showLabels.value) {
//            showLabels.value = true;             // scrolling up -> expand
//          }
//        }
//        return false;
//      }
//  Then wrap the body once: NotificationListener(onNotification: controller.handleScroll, child: ...)
//
//  RTL NOTE: the icon Row is pinned to TextDirection.ltr so the visual order is
//  driven ONLY by `visualItems` (which you mirror with `items.reversed` for AR).
//  This keeps the icons, the sliding indicator (Positioned.left) and the tap math
//  in the same left-based coordinate space, so isSelected is correct in Arabic too.
// ─────────────────────────────────────────────────────────────────────────────

import 'package:fundbucks/app/modules/home/controllers/contact_controller.dart';
import 'package:fundbucks/app/modules/home/controllers/home_controller.dart';
import 'package:fundbucks/app/modules/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fundbucks/app/utils/colors.dart';
import 'package:get/get.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

class StretchedBottomNavigationBar extends StatefulWidget {
  const StretchedBottomNavigationBar({super.key});

  @override
  State<StretchedBottomNavigationBar> createState() =>
      _StretchedBottomNavigationBarState();
}

class _StretchedBottomNavigationBarState
    extends State<StretchedBottomNavigationBar> {
  HomeController get controller => Get.find<HomeController>();

  // Visual slot under the finger while long-press dragging / swiping.
  // null  -> not dragging, indicator follows the real selected index.
  int? _dragSlot;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (con_) {
      final bool isAr = (Get.locale?.languageCode ?? 'en') == 'ar';

      return Obx(() {
        final bool isDark = ThemeController.to.getIsDarkMode;
        final bool showLabels = controller.showLabels.value;

        // Currently selected tab (logical index). If the highlight doesn't
        // follow your taps, swap this for `controller.delayIndex.value`.
        final int current = controller.index.value;

        // Logical order (baseItems index = the value sent to setIndex).
        final List<_GlassNavItem> baseItems = [
          _GlassNavItem(
            icon: 'assets/images/png/bottombar/Purchase Order.png',
            label: isAr ? 'the_reports'.tr : 'reports'.tr,
          ),
          _GlassNavItem(
            icon: 'assets/images/png/bottombar/Exchange.png',
            label: 'requests'.tr,
          ),
          _GlassNavItem(
            icon: 'assets/images/png/bottombar/Money Bag.png',
            label: 'account'.tr,
          ),
          _GlassNavItem(
            icon: 'assets/images/png/bottombar/marketing.png',
            label: 'marketing'.tr,
            highlighted:
                Get.find<ContactController>().checkIfTheresANewMessage(),
          ),
          _GlassNavItem(
            icon: 'assets/images/png/bottombar/Person.png',
            label: 'profile'.tr,
            highlighted: controller.passport_status.value == 0,
          ),
        ];

        final List<_IndexedItem> items = [
          for (int i = 0; i < baseItems.length; i++)
            _IndexedItem(index: i, item: baseItems[i]),
        ];

        // Visual left->right order. AR mirrors it (Profile on the left).
        final List<_IndexedItem> visualItems =
            !isAr ? items : items.reversed.toList();
        final int count = visualItems.length;

        // Visual slot (left->right position) of the currently selected item.
        int currentSlot = visualItems.indexWhere((e) => e.index == current);
        if (currentSlot < 0) currentSlot = 0;
        final int displaySlot = _dragSlot ?? currentSlot;

        final double bottomInset = MediaQuery.of(context).padding.bottom;
        final double barHeight = showLabels ? 72.h : 54.h; // collapse height

        void commitSlot(int slot) {
          controller.setIndex(visualItems[slot].index);
          con_.update();
          if (_dragSlot != null) setState(() => _dragSlot = null);
        }

        return Padding(
          padding: EdgeInsets.fromLTRB(
            14.w,
            0,
            14.w,
            bottomInset > 0 ? 8.h : 14.h, // float it off the bottom edge
          ),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeOutCubic,
            height: barHeight,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final double barWidth = constraints.maxWidth;
                final double itemWidth = barWidth / count;

                int slotAt(double dx) =>
                    (dx / itemWidth).floor().clamp(0, count - 1);

                return Stack(
                  fit: StackFit.expand,
                  children: [
                    // ── 1. The glass surface (visual only) ──
                    LiquidGlass.withOwnLayer(
                      shape: LiquidRoundedSuperellipse(borderRadius: 34),
                      settings: LiquidGlassSettings(
                        
                        thickness:isDark?6: 18,
                        refractiveIndex: 1.45,
                        blur: isDark?6:2,
                        glassColor: isDark
                            ? const Color.fromARGB(64, 0, 0, 0)
                            : const Color.fromARGB(51, 103, 103, 103),
                        lightIntensity: 2.2,
                        ambientStrength: 0.2,
                        saturation: 2.1,
                      ),
                      child: const SizedBox.expand(),
                    ),

                    // ── 2. Sliding selected indicator (frosted pill) ──
                    // `left` is absolute (ignores RTL) -> matches the LTR row below.
                    AnimatedPositioned(
                      duration: const Duration(milliseconds: 260),
                      curve: Curves.easeOutCubic,
                      left: displaySlot * itemWidth + 6.w,
                      width: itemWidth - 12.w,
                      top: 8.h,
                      bottom: 8.h,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20.r),
                          color:
                              Colors.white.withOpacity(isDark ? 0.10 : 0.30),
                          border: Border.all(
                            color: Colors.white
                                .withOpacity(isDark ? 0.20 : 0.45),
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.white.withOpacity(0.12),
                              blurRadius: 10,
                              spreadRadius: -2,
                            ),
                          ],
                        ),
                      ),
                    ),

                    // ── 3. Icons + labels + gestures (tap / long-press-drag) ──
                    Positioned.fill(
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTapUp: (d) => commitSlot(slotAt(d.localPosition.dx)),
                        // long-press then slide
                        onLongPressStart: (d) => setState(
                            () => _dragSlot = slotAt(d.localPosition.dx)),
                        onLongPressMoveUpdate: (d) => setState(
                            () => _dragSlot = slotAt(d.localPosition.dx)),
                        onLongPressEnd: (_) => commitSlot(displaySlot),
                        // plain horizontal swipe also slides
                        onHorizontalDragStart: (d) => setState(
                            () => _dragSlot = slotAt(d.localPosition.dx)),
                        onHorizontalDragUpdate: (d) => setState(
                            () => _dragSlot = slotAt(d.localPosition.dx)),
                        onHorizontalDragEnd: (_) => commitSlot(displaySlot),
                        // FORCE LTR so slot 0 is always leftmost, in both locales.
                        child: Directionality(
                          textDirection: TextDirection.ltr,
                          child: Row(
                            children: List.generate(count, (slot) {
                              return _buildItem(
                                entry: visualItems[slot],
                                isSelected: slot == displaySlot,
                                isDark: isDark,
                                showLabel: showLabels,
                              );
                            }),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        );
      });
    });
  }

  Widget _buildItem({
    required _IndexedItem entry,
    required bool isSelected,
    required bool isDark,
    required bool showLabel,
  }) {
    final _GlassNavItem item = entry.item;

    // Icon/label color: black (light) / grey (dark); amber for highlighted.
    final Color contentColor = item.highlighted
        ? Colors.amber
        : isDark
            ? (isSelected ? Colors.grey.shade300 : Colors.grey.shade600)
            : (isSelected ? Colors.black : Colors.black.withOpacity(0.55));

    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          AnimatedScale(
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeOutBack,
            scale: isSelected ? 1.20 : 0.9,
            child: Image.asset(item.icon, height: 22.h, color: contentColor),
          ),
          // Labels collapse away when scrolling down.
          AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            child: showLabel
                ? Padding(
                    padding: EdgeInsets.only(top: 3.h),
                    child: Text(
                      item.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      // keep Arabic glyphs shaping correctly inside the LTR row
                      textDirection: item.label.contains(RegExp(r'[\u0600-\u06FF]'))
                          ? TextDirection.rtl
                          : TextDirection.ltr,
                      style: TextStyle(
                        color: contentColor,
                        fontSize: Get.width > 450 ? 12 : 10.5,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w500,
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}

class _GlassNavItem {
  final String icon;
  final String label;
  final bool highlighted;

  const _GlassNavItem({
    required this.icon,
    required this.label,
    this.highlighted = false,
  });
}

class _IndexedItem {
  final int index;
  final _GlassNavItem item;

  const _IndexedItem({required this.index, required this.item});
}