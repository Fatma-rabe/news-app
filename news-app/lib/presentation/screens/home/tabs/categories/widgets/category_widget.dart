import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/config/theme/app_styles.dart';
import 'package:news_app/data_model/category_DM.dart';
import 'package:provider/provider.dart';
import 'package:news_app/core/providers/news_provider.dart';
import 'package:news_app/core/providers/settings_provider.dart';


class CategoryWidget extends StatelessWidget {
  final CategoryDM categoryDM;
  final int index;
  final VoidCallback? onTap;

  const CategoryWidget({
    super.key,
    required this.categoryDM,
    required this.index,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ?? () {
        final settingsProvider = Provider.of<SettingsProvider>(context, listen: false);
        final newsProvider = Provider.of<NewsProvider>(context, listen: false);

        newsProvider.fetchNews(
          category: categoryDM.title.toLowerCase(),
          language: settingsProvider.language,
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: categoryDM.bgColor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25.r),
            topRight: Radius.circular(25.r),
            bottomLeft: Radius.circular(index.isEven ? 25.r : 0.r),
            bottomRight: Radius.circular(index.isEven ? 0.r : 25.r),
          ),
        ),
        padding: EdgeInsets.all(12.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              categoryDM.imagePath,
              width: 100.w,
              height: 85,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 12.h),
            Text(
              categoryDM.title,
              style: AppStyles.categoryTitle,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
