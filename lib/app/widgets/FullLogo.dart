import 'package:fundbucks/app/utils/colors.dart';
import 'package:flutter/widgets.dart';

class FullLogo extends StatelessWidget {
  const FullLogo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("FundBucks",
            style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
                color: mainColor)),
        Image.asset(
          "assets/images/pngLogo.png",
          width: 60,
        ),
      ],
    );
  }
}
