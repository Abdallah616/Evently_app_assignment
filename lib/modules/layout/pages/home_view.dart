import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app_c21/core/config/theme/app_colors.dart';
import 'package:evently_app_c21/core/extension/padding_ext.dart';
import 'package:evently_app_c21/core/firebase_utils/firestore_services.dart';
import 'package:evently_app_c21/core/gen/assets.gen.dart';
import 'package:evently_app_c21/data_source/category_data.dart';
import 'package:evently_app_c21/models/event_data_model.dart';
import 'package:evently_app_c21/modules/add_event/widgets/tab_item.dart';
import 'package:evently_app_c21/modules/layout/widgets/event_card_item.dart';
import 'package:evently_app_c21/provider/settings_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = Provider.of<SettingsProvider>(context);
    final isDark = provider.isDark();
    final currentLanguage = provider.currentLanguage;
    final user = FirebaseAuth.instance.currentUser;
    final userName =
        (user?.displayName != null && user!.displayName!.trim().isNotEmpty)
        ? user.displayName!
        : (user?.email?.split('@').first ?? 'User');
    return SafeArea(
      child: Column(
        spacing: 24,
        crossAxisAlignment: .start,
        children: [
          Column(
            crossAxisAlignment: .start,
            children: [
              SizedBox(height: 16),
              Row(
                children: [
                  Text(
                    "Welcome Back ✨",
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: isDark
                          ? AppColors.secTextColorDark
                          : AppColors.secTextColor,
                    ),
                  ),
                  Spacer(),
                  isDark
                      ? Assets.icons.moon.svg(height: 24, width: 24)
                      : Assets.icons.sun.svg(height: 24, width: 24),
                  SizedBox(width: 8),
                  Container(
                    padding: .symmetric(horizontal: 6, vertical: 4),
                    decoration: BoxDecoration(
                      color: theme.primaryColor,
                      borderRadius: .circular(8),
                    ),
                    child: Text(
                      currentLanguage == 'en' ? 'EN' : 'AR',
                      style: theme.textTheme.bodyMedium!.copyWith(
                        color: theme.colorScheme.onPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ).setHorizontalPadding(context, 16, enableMediaQuery: false),
              Text(
                userName,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: isDark
                      ? AppColors.mainTextColorDark
                      : AppColors.mainTextColor,
                ),
              ).setHorizontalPadding(context, 16, enableMediaQuery: false),
            ],
          ),
          DefaultTabController(
            length: CategoryData.categories.length,
            child: TabBar(
              onTap: (index) {
                setState(() {
                  selectedIndex = index;
                });
              },
              overlayColor: WidgetStateProperty.all(Colors.transparent),
              isScrollable: true,
              tabAlignment: .start,
              padding: .symmetric(horizontal: 16),
              labelPadding: .symmetric(horizontal: 4),
              dividerHeight: 0,
              indicator: BoxDecoration(),
              tabs: CategoryData.categories.map((category) {
                return TabItem(
                  categoryModel: category,
                  isSelected:
                      selectedIndex ==
                      CategoryData.categories.indexOf(category),
                );
              }).toList(),
            ),
          ),

          StreamBuilder<QuerySnapshot<EventDataModel>>(
            stream: FirestoreServices.getStreamDataFromFirestore(
              CategoryData.categories[selectedIndex].id,
            ),

            builder: (context, snapshot) {
              /// 1- error
              /// 2- wait
              /// 3- success

              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Text(snapshot.error.toString());
              }

              List<EventDataModel> events = snapshot.data!.docs.map((data) {
                return data.data();
              }).toList();

              if (events.isEmpty) {
                return Center(child: Text("No Events Yet"));
              }
              return Expanded(
                child: ListView.separated(
                  padding: .symmetric(horizontal: 16),
                  itemBuilder: (context, index) {
                    return EventCardItem(eventDataModel: events[index]);
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(height: 16);
                  },
                  itemCount: events.length,
                ),
              );
            },
          ),
          // FutureBuilder<List<EventDataModel>>(
          //   future: FirestoreServices.getDataFromFirestore(
          //     CategoryData.categories[selectedIndex].id,
          //   ),
          //   builder: (context, snapshot) {
          //     /// 1- error
          //     /// 2- wait
          //     /// 3- success
          //
          //     if (snapshot.connectionState == ConnectionState.waiting) {
          //       return Center(child: CircularProgressIndicator());
          //     }
          //
          //     if (snapshot.hasError) {
          //       return Text(snapshot.error.toString());
          //     }
          //
          //     List<EventDataModel> events = snapshot.data ?? [];
          //
          //     if (events.isEmpty) {
          //       return Center(child: Text("No Events Yet"));
          //     }
          //     return Expanded(
          //       child: ListView.separated(
          //         padding: .symmetric(horizontal: 16),
          //         itemBuilder: (context, index) {
          //           return EventCardItem(eventDataModel: events[index]);
          //         },
          //         separatorBuilder: (context, index) {
          //           return SizedBox(height: 16);
          //         },
          //         itemCount: events.length,
          //       ),
          //     );
          //   },
          // ),
        ],
      ),
    );
  }
}
