import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class MoneyAnimation extends StatefulWidget {
  @override
  _MoneyAnimationState createState() => _MoneyAnimationState();
}

class _MoneyAnimationState extends State<MoneyAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _showAnimation = true;
  bool _isCompositionReady = false;
  late LottieComposition _composition;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
    _loadAnimation();
  }

  Future<void> _loadAnimation() async {
    final composition = await AssetLottie('assets/animation/money.json').load();
    final totalDuration = composition.duration;

    final start = Duration(seconds: 3);
    final end = Duration(seconds: 6);
    final partialDuration = end - start;

    _controller.duration = partialDuration;
    _controller.value = start.inMilliseconds / totalDuration.inMilliseconds;

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        setState(() {
          _showAnimation = false;
        });
      }
    });

    if (mounted) {
      setState(() {
        _composition = composition;
        _isCompositionReady = true;
      });
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: _showAnimation
          ? (_isCompositionReady
              ? Lottie(
                  composition: _composition,
                  controller: _controller,
                )
              : const SizedBox.shrink()) // Hide until ready
          : const SizedBox(),
    );
  }
}
