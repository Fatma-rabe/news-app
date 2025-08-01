import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/config/theme/app_styles.dart';
import 'package:news_app/data_model/category_DM.dart';
import 'package:news_app/presentation/screens/home/tabs/categories/widgets/category_widget.dart';
import 'package:provider/provider.dart';
import 'package:news_app/core/providers/news_provider.dart';
import 'package:news_app/core/providers/settings_provider.dart';
import 'package:news_app/presentation/screens/home/tabs/news_list.dart';

class Categories extends StatefulWidget {
  const Categories({super.key});

  @override
  State<Categories> createState() => _CategoriesState();
}

class _CategoriesState extends State<Categories> {
  CategoryDM? selectedCategory;

  @override
  void initState() {
    super.initState();
    // Fetch news for the first category when screen loads
    _fetchNewsForFirstCategory();
  }

  void _fetchNewsForFirstCategory() {
    if (CategoryDM.getCategoriesList().isNotEmpty) {
      final settingsProvider = Provider.of<SettingsProvider>(context, listen: false);
      final newsProvider = Provider.of<NewsProvider>(context, listen: false);
      
      setState(() {
        selectedCategory = CategoryDM.getCategoriesList().first;
      });
      
      newsProvider.fetchNews(
        category: selectedCategory!.title.toLowerCase(),
        language: settingsProvider.language,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.all(8.0),
      child: Column(
        children: [
          Text(
            'Pick your category\nof interest',
            style: AppStyles.picCategory,
          ),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 1,
                      crossAxisSpacing: 25.w,
                      mainAxisSpacing: 20.h,
                    ),
                    itemBuilder: (context, index) =>
                        CategoryWidget(
                          categoryDM: CategoryDM.getCategoriesList()[index],
                          index: index,
                          onTap: () {
                            setState(() {
                              selectedCategory = CategoryDM.getCategoriesList()[index];
                            });
                            
                            final settingsProvider = Provider.of<SettingsProvider>(context, listen: false);
                            final newsProvider = Provider.of<NewsProvider>(context, listen: false);
                            
                            newsProvider.fetchNews(
                              category: selectedCategory!.title.toLowerCase(),
                              language: settingsProvider.language,
                            );
                          },
                        ),
                    itemCount: CategoryDM.getCategoriesList().length,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: selectedCategory != null
                      ? NewsList(
                          category: selectedCategory!.title.toLowerCase(),
                          language: Provider.of<SettingsProvider>(context, listen: false).language,
                        )
                      : const Center(child: CircularProgressIndicator()),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
