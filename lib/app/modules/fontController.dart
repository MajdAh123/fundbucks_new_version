// app/modules/font_controller.dart
import 'package:fundbucks/app/data/presistent/presistent_data.dart';
import 'package:get/get.dart';

enum FontSizeOption { small, normal, big }

class FontController extends GetxController {
  var fontSizeOption = FontSizeOption.normal.obs;
  final presistentData = PresistentData();
  double get scaleFactor {
    switch (fontSizeOption.value) {
      case FontSizeOption.small:
        return 0.8;
      case FontSizeOption.normal:
        return 1.0;
      case FontSizeOption.big:
        return 1.1;
    }
  }

  void setFontSize(FontSizeOption option) {
    fontSizeOption.value = option;
    presistentData.writeFontSize(option.name);
    update();
  }

  getFontSize() {
    String fontSize = presistentData.readFontSize() ?? "big";

    if (fontSize == "normal") {
      // presistentData.writeFontSize(fontSize);
      fontSizeOption.value = FontSizeOption.normal;
      return;
    }
    if (fontSize == "small") {
      // presistentData.writeFontSize(fontSize);
      fontSizeOption.value = FontSizeOption.small;
      return;
    }
    if (fontSize == "big") {
      // presistentData.writeFontSize(fontSize);
      fontSizeOption.value = FontSizeOption.big;
      return;
    }
  }

  @override
  void onInit() {
    getFontSize();
    // TODO: implement onInit
    super.onInit();
  }
}
