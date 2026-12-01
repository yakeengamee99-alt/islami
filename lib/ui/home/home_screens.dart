import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:islami/core/theme/app_colors.dart';
import 'package:islami/ui/home/tabs/hadeth_tabs.dart';
import 'package:islami/ui/home/tabs/quran_tabs.dart';
import 'package:islami/ui/home/tabs/sebha_tabs.dart';
import 'package:islami/ui/home/widget/base_tab.dart';

class HomeScreens extends StatefulWidget {
  HomeScreens({super.key});

  @override
  State<HomeScreens> createState() => _HomeScreensState();
}

class _HomeScreensState extends State<HomeScreens> {
  List<Widget> tabs = [
    BaseTab(image: "assets/images/quran_bg (1).png", child: QuranTabs()),
    BaseTab(image: "assets/images/hadeth_bg.png", child: HadethTabs()),
    BaseTab(image: "assets/images/ssebha_bg.png", child: SebhaTabs()),
    BaseTab(image: "assets/images/radio_bg.png", child: Placeholder()),
    BaseTab(image: "assets/images/time_bg.png", child: Placeholder()),
  ];
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: tabs[index],
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: _BottomNavigationBarWidget(
              "assets/images/Vector (1).png",
              index == 1,
            ),
            label: "Quran",
          ),
          BottomNavigationBarItem(
            icon: _BottomNavigationBarWidget(
              "assets/images/ic_hadeth.png",
              index == 2,
            ),
            label: "Hadeth",
          ),
          BottomNavigationBarItem(
            icon: _BottomNavigationBarWidget(
              "assets/images/ic_sebha.png",
              index == 3,
            ),
            label: "Sebha",
          ),
          BottomNavigationBarItem(
            icon: _BottomNavigationBarWidget(
              "assets/images/ic_radio.png",
              index == 4,
            ),
            label: "Radio",
          ),
          BottomNavigationBarItem(
            icon: _BottomNavigationBarWidget(
              "assets/images/ic_time.png",
              index == 5,
            ),
            label: "Time",
          ),
        ],
        currentIndex: index,
        onTap: (newIndex) {
          index = newIndex;
          setState(() {});
        },
        backgroundColor: AppColors.gold,
        selectedItemColor: AppColors.white,
        unselectedItemColor: AppColors.black,
        showSelectedLabels: true,
        showUnselectedLabels: false,

        type: BottomNavigationBarType.fixed,
      ),
    );
  }

  Widget _BottomNavigationBarWidget(String path, bool isSelected) {
    return AnimatedContainer(
      duration: Duration(microseconds: 800),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),

      decoration: BoxDecoration(
        color: isSelected ? AppColors.black.withAlpha(70) : Colors.transparent,
        borderRadius: BorderRadius.circular(100),
      ),

      child: ImageIcon(AssetImage(path)),
    );
  }
}
