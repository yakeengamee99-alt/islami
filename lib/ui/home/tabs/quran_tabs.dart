import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami/core/routes/app_routes.dart';
import 'package:islami/core/theme/app_colors.dart';
import 'package:islami/core/theme/app_fonts.dart';
import 'package:islami/models/sura.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QuranTabs extends StatefulWidget {
  QuranTabs({super.key});

  @override
  State<QuranTabs> createState() => _QuranTabsState();
}

class _QuranTabsState extends State<QuranTabs> {
  List<Sura> surasList = generateContent();
  List<Sura> searchList = [];
  List<Sura> mostRecentList = [];
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _getMostRecentList();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: searchController,
              style: labelLarge(colors: AppColors.white),
              onChanged: _search,
              decoration: InputDecoration(
                prefixIcon: ImageIcon(
                  AssetImage("assets/images/Vector (1).png"),
                  color: AppColors.gold,
                ),
                hint: Text(
                  "Search for.....",
                  style: labelMedium(colors: AppColors.white),
                ),
                filled: true,
                fillColor: AppColors.black.withAlpha(70),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: AppColors.gold),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: AppColors.gold),
                ),
              ),
            ),
          ),
        ),
        if (searchList.isEmpty && searchController.text.isEmpty)
          ..._homeBody(context),
        if (searchList.isNotEmpty || searchController.text.isNotEmpty)
          _searchBody(context),
      ],
    );
  }

  Future<void> _onSuraPress(String suraId) async {
    SharedPreferences preference = await SharedPreferences.getInstance();

    List<String> mostRecentIds = preference.getStringList("mostRecent") ?? [];

    if (mostRecentIds.contains(suraId)) {
      mostRecentIds.remove(suraId);
    }

    mostRecentIds.insert(0, suraId);

    await preference.setStringList("mostRecent", mostRecentIds);

    await _getMostRecentList();
  }

  Future<void> _getMostRecentList() async {
    SharedPreferences preference = await SharedPreferences.getInstance();

    List<String> mostRecentIds = preference.getStringList("mostRecent") ?? [];

    mostRecentList = [];

    for (var id in mostRecentIds) {
      int? parsedId = int.tryParse(id);

      if (parsedId != null) {
        int suraIndex = parsedId - 1;

        if (suraIndex >= 0 && suraIndex < surasList.length) {
          mostRecentList.add(surasList[suraIndex]);
        }
      }
    }

    if (mounted) {
      setState(() {});
    }
  }

  void _search(String input) {
    if (input.isEmpty) {
      setState(() {
        searchList = [];
      });
      return;
    }

    if (RegExp(r'^[a-zA-Z\s-]+$').hasMatch(input)) {
      searchList = surasList
          .where(
            (sura) => sura.nameEn.toLowerCase().contains(input.toLowerCase()),
          )
          .toList();
    } else if (RegExp(r'^[\u0621-\u064A\s]+$').hasMatch(input)) {
      searchList = surasList
          .where((sura) => sura.nameAr.contains(input))
          .toList();
    } else {
      searchList = [];
    }

    setState(() {});
  }

  Widget _searchBody(BuildContext context) {
    if (searchList.isEmpty) {
      return SliverToBoxAdapter(
        child: Container(
          height: MediaQuery.of(context).size.height * 0.3,
          alignment: .center,
          child: Text("No Result Found", style: labelLarge()),
        ),
      );
    }

    return SliverList.separated(
      itemBuilder: (_, index) => _suraCard(searchList[index], context),
      separatorBuilder: (_, _) =>
          Divider(color: AppColors.white, indent: 40, endIndent: 40),
      itemCount: searchList.length,
    );
  }

  List<Widget> _homeBody(BuildContext context) {
    return [
      if (mostRecentList.isNotEmpty)
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text("Most Recent", style: labelLarge()),
          ),
        ),
      if (mostRecentList.isNotEmpty)
        SliverToBoxAdapter(
          child: SizedBox(
            height: 150,
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: .horizontal,
              itemBuilder: (_, index) =>
                  _mostRecentCard(mostRecentList[index], context),
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemCount: mostRecentList.length,
            ),
          ),
        ),
      SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text("Sura List", style: labelLarge()),
        ),
      ),
      SliverList.separated(
        itemBuilder: (_, index) => _suraCard(surasList[index], context),
        separatorBuilder: (_, _) =>
            Divider(color: AppColors.white, indent: 40, endIndent: 40),
        itemCount: surasList.length,
      ),
    ];
  }

  Widget _mostRecentCard(Sura sura, BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.suraDetails, arguments: sura);
        _onSuraPress(sura.id.toString());
      },
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.gold,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          children: [
            Column(
              mainAxisAlignment: .spaceBetween,
              crossAxisAlignment: .start,
              children: [
                Text(
                  sura.nameEn,
                  style: labelLarge(colors: AppColors.black, weight: .bold),
                ),
                Text(
                  sura.nameAr,
                  style: labelLarge(colors: AppColors.black, weight: .bold),
                ),
                Text(
                  sura.versesNumber,
                  style: labelMedium(colors: AppColors.black, weight: .bold),
                ),
              ],
            ),
            Image.asset("assets/images/HadithCardBackGround 1.png"),
          ],
        ),
      ),
    );
  }

  Widget _suraCard(Sura sura, BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.suraDetails, arguments: sura);
        _onSuraPress(sura.id.toString());
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          spacing: 16,
          children: <Widget>[
            Stack(
              alignment: .center,
              children: [
                ImageIcon(
                  AssetImage("assets/images/Sura Number.png"),
                  size: 64,
                  color: AppColors.white,
                ),
                Text((sura.id + 1).toString(), style: labelLarge()),
              ],
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(sura.nameEn, style: labelLarge()),
                  Text(sura.versesNumber, style: labelLarge()),
                ],
              ),
            ),
            Text(sura.nameAr, style: labelLarge()),
          ],
        ),
      ),
    );
  }
}
