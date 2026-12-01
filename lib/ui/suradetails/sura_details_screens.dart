import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:islami/core/theme/app_colors.dart';
import 'package:islami/core/theme/app_fonts.dart';
import 'package:islami/models/sura.dart';

class SuraDetailsScreens extends StatefulWidget {
  final Sura sura;
  const SuraDetailsScreens({super.key, required this.sura});

  @override
  State<SuraDetailsScreens> createState() => _SuraDetailsScreensState();
}

class _SuraDetailsScreensState extends State<SuraDetailsScreens> {
  String? content;
  @override
  void initState() {
    super.initState();
    _loadSura();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        backgroundColor: AppColors.black,
        foregroundColor: AppColors.gold,
        title: Text(widget.sura.nameEn),
        surfaceTintColor: Colors.transparent,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Image.asset("assets/images/img_left_corner.png", width: 100),
                Expanded(
                  child: Text(
                    widget.sura.nameAr,
                    style: titleLarge(colors: AppColors.gold),
                    textAlign: .center,
                  ),
                ),
                Image.asset("assets/images/img_right_corner.png", width: 100),
              ],
            ),
          ),
          Expanded(
            child: content == null
                ? Center(
                    child: CircularProgressIndicator(color: AppColors.gold),
                  )
                : Directionality(
                    textDirection: TextDirection.rtl,
                    child: SingleChildScrollView(
                      padding: EdgeInsets.all(16),
                      child: Text(
                        content!,
                        style: titleMedium(colors: AppColors.gold),
                        textAlign: .center,
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Future<void> _loadSura() async {
    var data = await rootBundle.loadString(
      "assets/files/${widget.sura.id}.txt",
    );
    List<String> verses = data.trim().split("\n");
    String content = " ";
    for (int i = 0; i < verses.length; i++) {
      content = "$content [${i}] ${verses[i]} ";
    }
    this.content = content;
    setState(() {});
  }
}
