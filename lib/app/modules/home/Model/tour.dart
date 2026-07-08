import 'package:get/get.dart';

class Tour {
  String title;
  String subtitle;
  String body;
  double top;
  double start;
  bool hasArrow;
  bool islast;
  Tour({
    required this.title,
    required this.subtitle,
    required this.body,
    required this.top,
    required this.start,
    this.hasArrow = true,
    this.islast = false,
  });
}

List<Tour> tours = [
  Tour(
      title: "welcome_title",
      subtitle: "",
      body: "welcome_body",
      top: 240,
      start: 0,
      hasArrow: false),
  // Tour(
  //     title: "market_news_title",
  //     subtitle: "market_news_subtitle",
  //     body: "market_news_body",
  //     top: 40,
  //     start: 20),
  Tour(
      title: "market_value_title",
      subtitle: "market_value_subtitle",
      body: "market_value_body",
      top: 240,
      start: (Get.width * .5) - 40),
  Tour(
      title: "return_value_title",
      subtitle: "return_value_subtitle",
      body: "return_value_body",
      top: 300,
      start: (Get.width * .65) - 40),
  Tour(
      title: "return_rate_title",
      subtitle: "return_rate_subtitle",
      body: "return_rate_body",
      top: 300,
      start: (Get.width * .35) - 40),
  Tour(
      title: "performance_chart_title",
      subtitle: "performance_chart_subtitle",
      body: "performance_chart_body",
      // top: 400,
      top: Get.height<700?Get.height- 350:380,
      start: (Get.width * .80) - 40),
  Tour(
      title: "asset_allocation_title",
      subtitle: "asset_allocation_subtitle",
      body: "asset_allocation_body",
      top: Get.height<700? 200:210,
      start: (Get.width * .80) - 40,
      islast: true,
      hasArrow: false),
];
