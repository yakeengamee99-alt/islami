import 'package:flutter/cupertino.dart';

class BaseTab extends StatelessWidget {
  final String image;
  final Widget child;

  const BaseTab({super.key, required this.image, required this.child});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
      ),
      child: Column(
        children: [
          SafeArea(
            top: true,
            bottom: false,

            child: Image.asset(
              "assets/images/img_header.png",
              width: MediaQuery.of(context).size.width * 0.6,
            ),
          ),

          Expanded(child: child),
        ],
      ),
    );
  }
}
