import 'package:flutter/material.dart';
import 'package:islami/core/theme/app_colors.dart';
import 'package:islami/core/theme/app_fonts.dart';

class SebhaTabs extends StatefulWidget {
  const SebhaTabs({super.key});

  @override
  State<SebhaTabs> createState() => _SebhaTabsState();
}

class _SebhaTabsState extends State<SebhaTabs> {
  final List<String> azkar = ["سبحان الله", "الحمد لله", "الله أكبر"];

  int counter = 0;
  int currentIndex = 0;
  double turns = 0.0;

  void _onSebhaTap() {
    setState(() {
      counter++;
      turns += 1 / 30; // دوران خفيف مع كل تسبيحة

      if (counter == 30) {
        counter = 0;
        currentIndex = (currentIndex + 1) % azkar.length;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 16),
          Text(
            "سَبِّحِ اسْمَ رَبِّكَ الأعلى",
            style: labelLarge(
              colors: AppColors.white,
              weight: FontWeight.bold,
            ).copyWith(fontSize: 32),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Expanded(
            child: GestureDetector(
              onTap: _onSebhaTap,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // رأس السبحة (ثابت)
                  Image.asset(
                    "assets/images/sebha_head.png", // عدّل الاسم حسب ملف الصور عندك
                    height: 85,
                  ),
                  // جسم السبحة (يدور مع الضغط) + النص والعداد في المنتصف
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      AnimatedRotation(
                        turns: turns,
                        duration: const Duration(milliseconds: 250),
                        child: Image.asset(
                          "assets/images/sebha_body.png", // عدّل الاسم حسب ملف الصور عندك
                          width: MediaQuery.of(context).size.width * 0.78,
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            azkar[currentIndex],
                            style: labelLarge(
                              colors: AppColors.white,
                              weight: FontWeight.bold,
                            ).copyWith(fontSize: 32),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            "$counter",
                            style: labelLarge(
                              colors: AppColors.white,
                              weight: FontWeight.bold,
                            ).copyWith(fontSize: 32),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
