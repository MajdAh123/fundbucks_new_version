import 'dart:async';

import 'package:fundbucks/app/data/models/models.dart';
import 'package:fundbucks/app/modules/home/bindings/home_binding.dart';
import 'package:fundbucks/app/modules/home/controllers/home_controller.dart';
import 'package:fundbucks/app/modules/home/providers/account_page_provider.dart';
import 'package:fundbucks/app/modules/portfolio_information/providers/portfolio_provider.dart';
import 'package:fundbucks/app/utils/colors.dart';
import 'package:fundbucks/app/utils/extension.dart';
import 'package:fundbucks/app/utils/functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_client_sse/flutter_client_sse.dart';
import 'package:get/get.dart';

import '../providers/auth_provider.dart';
import '../providers/contact_provider.dart';
import '../providers/operation_page_provider.dart';
import '../providers/report_provider.dart';
import 'contact_controller.dart';
import 'operation_controller.dart';
import 'profile_controller.dart';
import 'report_controller.dart';

class AccountController extends GetxController {
  final AccountPageProvider accountPageProvider;
  late final Timer _timer;

  AccountController({
    required this.accountPageProvider,
    required this.portfolioProvider,
  });

  final PortfolioProvider portfolioProvider;

  final homeController = Get.find<HomeController>();

  final ScrollController scrollController = ScrollController();

  var stock = Stocks().obs;
  var chart = Chart().obs;

  var choice = 0.obs;

  var isLoadingChart = false.obs;
  var isLoading = true.obs;

  var portfolioSelect = ''.obs;

  void setIsLoading(bool value) => isLoading.value = value;

  bool getIsLoading() => isLoading.value;
  String? getPortfolioSelect() {
    if(Get.locale?.languageCode.compareTo('ar') ==0){
    return getPlans().where((e)=>e.id == homeController.getActivePlan_id()).first.enName;

    }else{
    return getPlans().where((e)=>e.id == homeController.getActivePlan_id()).first.name;

    }
        // portfolioSelect.value.isEmpty ? null : portfolioSelect.value;
  }
  
  RxList<Plan> portfolios = <Plan>[].obs;
  void setStock(value) => stock.value = value;
  Stocks? getStock() => stock.value;

  void setChart(value) => chart.value = value;
  Chart? getChart() => chart.value;

  void setChoice(int value) => choice.value = value;
  int getChoice() => choice.value;

  void setChartWallet(List<Wallet> value) {
    var chart = getChart();
    chart?.wallet = value;
    setChart(chart);
    update();
  }

  List<Plan> getPlans() => portfolios.value;
  void setPlans( List<Plan> val) => portfolios.value=val;

  Gold? getGold() => getStock()?.gold;
  Oil? getOil() => getStock()?.oil;
  Dao? getDao() => getStock()?.dao;
  void getPortfolios() {
    setIsLoading(true);
    portfolioProvider.getPortfolio().then((value) {
      // log("getPortfolios() status code: ${value.statusCode}");
      if (value.statusCode == 200) {
        final baseSuccessModel = BaseSuccessModel.fromJson(value.body);
        print("planssss:$baseSuccessModel");

        final createPortfolioModel =
            CreatePortfolio.fromJson(baseSuccessModel.data!);
            print("plansssscount:${createPortfolioModel.plans!.length}");
        // portfolios.value = createPortfolioModel.plans ?? [];
        setPlans(createPortfolioModel.plans ?? []);

        // Get.showSnackbar(GetSnackBar(
        //   title: 'success'.tr,
        //   message: 'data_fetched'.tr,
        //   duration: const Duration(seconds: defaultSnackbarDuration),
        // ));
      }
      setIsLoading(false);
    }, onError: (error, stacktrace) {
      print(error);
    });
  }

  void setPortfolioSelect(String? value, {bool isupdate = true}) {
    portfolioSelect.value = value ?? '';
    print(portfolioSelect.value);
    // homeController.setIsLoading(true);

    for (var e in getPlans()) {
      var key = Functions.getTranslate(enValue: e.enName!, arValue: e.name!);
      if (e.enName == value) {
        homeController.setCurrentActivePlan_id(e.id ?? 0);
        print("uuuubhsbahd:${e.id}");
        if (isupdate) {
          changeActivePlane(e.id ?? 0);
        }
      }
      if (portfolioSelect.compareTo(key) == 0) {
        // print('er');
        // if (getCurrencies().isNotEmpty) {
        //   setCurrencySelect(getCurrencies().first.currencyId);
        // }
        // plan.value = e;
        // planDetailsTextEditingController.value.text = Functions.getTranslate(
        //   enValue: e.enNotes!,
        //   arValue: e.notes!,
        // );
        // planInterestTypeTextEditingController.value.text =
        //     Get.locale?.languageCode.compareTo('ar') == 0
        //         ? e.returnType?.name ?? ''
        //         : e.returnType?.enName ?? '';
        // planWithdrawDaysTextEditingController.value.text =
        //     Get.locale?.languageCode.compareTo('ar') == 0
        //         ? e.withdrawalPeriod?.name ?? ''
        //         : e.withdrawalPeriod?.enName ?? '';
        // planExepectedReturnTextEditinController.value.text =
        //     e.interestPercent ?? '';
      }
    }
  }

  List<AssetModel> getWallets() {
    List<AssetModel> list = [];
    print(getChart()?.wallet?.length);
    if (getChart()?.wallet?.length == 0 ||
        getChart()?.wallet?.length == 1 ||
        getChart()?.wallet == null ||
        homeController.getUser()?.pauseCalc == 1) {
      return [
        AssetModel(
          name: 'cash_money'.tr,
          percent: 1,
          value: homeController.getUser()?.currentValue == 0
              ? double.parse(homeController.getUser()?.balance ?? '0')
              : double.parse(homeController.getUser()?.currentValue ?? '0'),
          color: getCashColor(),
        ),
      ];
    } else {
      for (var wallet in getChart()!.wallet!) {
        if (getChart()!.wallet!.last == wallet) {
          break;
        }
        list.add(AssetModel(
          name: Functions.getTranslate(
              enValue: wallet.data?.enName ?? '',
              arValue: wallet.data?.name ?? ''),
          percent: wallet.newPercent ?? 0,
          value: wallet.value ?? 0,
          color: wallet.data?.pivot?.color?.toColor(),
        ));
      }
    }

    list.sort((a, b) => a.percent.compareTo(b.percent));
    for (var wallet in getChart()!.wallet!) {
      if (getChart()!.wallet!.last == wallet) {
        list.add(AssetModel(
          name: 'cash_money'.tr,
          percent: wallet.percent ?? 0,
          value: wallet.value ?? 0,
          color: getCashColor(),
        ));
      }
    }
debugPrint('percents: ${list.map((a) => a.percent).toList()}  sum=${list.fold<double>(0,(s,a)=>s+a.percent)}');

    // list.sort((a, b) => cashColor.value.compareTo(b.color.value));
    // update();
    return list;
  }

  Color getCashColor() {
    return homeController.getUser()?.isBankVer == 0
        ? cashColorNonActive
        : cashColor;
  }

  Color getAmountColor(double value) {
    if (value == 0) {
      return unselectedBottomBarItemColorLightTheme;
    }

    return value > 0 ? successColor : Colors.red;
  }

  dynamic getInvestmentData() {
    if (getChart()?.investmentChart?.investments == null) {
      if (getChoice() == 0) {
        return DaysChartData(
          days: [''],
          totalInvestmentAmount: [0],
          firstDeposit: FirstDeposit(date: null, value: 0),
        );
      } else if (getChoice() == 1) {
        return MonthsChartData(months: [''], totalInvestmentAmount: [0]);
      } else {
        return YearsChartData(years: [''], totalInvestmentAmount: [0]);
      }
    }
    return getChart()?.investmentChart?.investments;
  }

  // ChartData? getWithdrawsData() => getChart()?.investmentChart?.withdraws;

  void setIsLoadingChart(value) => isLoadingChart.value = value;
  bool getIsLoadingChart() => isLoadingChart.value;

  @override
  void onInit() {
    startTimer();
    getHomePageData(
      getChoice().toString(),
    );
    getPortfolios();
    // getStocksApi();
    super.onInit();
    ever(choice, (value) {
      getHomePageData(value.toString());
    });
  }

  void startTimer() {
    getStocksApi();
    _timer = Timer.periodic(Duration(seconds: 30), (_) {
      getStocksApi();
    });
  }

  void getStocksApi() {
    accountPageProvider.getStocks().then((value) {
      print(value.body);
      print(value.statusCode);
      if (value.statusCode == 200) {
        if (value.body.toString().isNotEmpty) {
          final stock = Stocks.fromJson(value.body);
          setStock(stock);
        }
      }
    });
  }

  void changeActivePlane(int id) async {
    FormData _formdata = FormData({"plan_id": id.toString()});
    homeController.setIsChangingWallet(true);
    // homeController.update();
    // setIsLoadingChart(true);
    print("Loadinnnnn");
    await accountPageProvider.updateActivePlan(_formdata).then((value) async {
      print(value.body);
      print(value.statusCode);
      if (value.statusCode == 200) {
        // if (value.body.toString().isNotEmpty) {
        //   final stock = Stocks.fromJson(value.body);
        //   setStock(stock);
        // }

        // homeController.getUserApi();
        // getStocksApi();
        // getHomePageData(choice.value.toString());
        // homeController.getIsThereNewNotification();
        // getWallets();
        // update();
        await Get.delete<ContactProvider>();
        await Get.delete<ContactController>();

        await Get.delete<OperationPageProvider>();
        await Get.delete<OperationController>();

        await Get.delete<ReportProvider>();
        await Get.delete<ReportController>();

        await Get.delete<AccountPageProvider>();
        await Get.delete<AccountController>();

        await Get.delete<PortfolioProvider>();

        await Get.delete<AuthProvider>();
        await Get.delete<ProfileController>();
        await Get.delete<HomeController>();

        // Reinitialize them
        HomeBinding().dependencies();
        await Future.delayed(Duration(seconds: 5))
            .then((value) => homeController.update());
      }
    });
    homeController.setIsChangingWallet(false);

    // homeController.setIsLoading(false);
    // setIsLoadingChart(false);
  }

  void getHomePageData(String type) {
    setIsLoadingChart(true);
    accountPageProvider
        .getHomePageData(type, plan_id: homeController.getActivePlan_id())
        .then((value) {
      print(value.body);
      print(value.statusCode);
      setIsLoadingChart(false);
      if (value.statusCode == 200) {
        if (value.body.toString().isNotEmpty) {
          final chart = Chart.fromJson(value.body);
          print("++++++++++++++++++");
          print(chart.investmentChart?.investments ?? []);
          print("++++++++++++++++++");

          setChart(chart);
          update();
        }
      }
    });
  }

  void scrollToItem() {
    scrollController.animateTo(
      700.h, // Adjust this value to match the position of the item you want to scroll to
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    // _ticker.stop(cancel: true);
    _timer.cancel();
  }
}
