import 'package:evently_app_c21/core/config/routing/app_routing_name.dart';
import 'package:evently_app_c21/core/config/theme/app_colors.dart';
import 'package:evently_app_c21/core/firebase_utils/firestore_services.dart';
import 'package:evently_app_c21/core/gen/assets.gen.dart';
import 'package:evently_app_c21/data_source/category_data.dart';
import 'package:evently_app_c21/models/event_data_model.dart';
import 'package:evently_app_c21/provider/settings_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EventCardItem extends StatelessWidget {
  final EventDataModel eventDataModel;

  const EventCardItem({super.key, required this.eventDataModel});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = Provider.of<SettingsProvider>(context);
    final isDark = provider.isDark();

    return Bounceable(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutingNames.eventDetails,
          arguments: eventDataModel,
        );
      },
      child: Container(
        height: 195,
        width: double.infinity,
        padding: .all(8),
        decoration: BoxDecoration(
          color: isDark ? AppColors.backGroundDark : AppColors.white,
          borderRadius: .circular(16),
          border: .all(color: isDark ? AppColors.strokeDark : AppColors.stroke),
          image: DecorationImage(
            image: AssetImage(
              isDark
                  ? CategoryData.getCategoryByID(eventDataModel.categoryID)
                        .imageDark
                  : CategoryData.getCategoryByID(eventDataModel.categoryID)
                        .image,
            ),
          ),
        ),
        child: Column(
          crossAxisAlignment: .start,
          mainAxisAlignment: .spaceBetween,
          children: [
            Container(
              padding: .all(8),
              decoration: BoxDecoration(
                color: isDark ? AppColors.backGroundDark : AppColors.backGround,
                borderRadius: .circular(8),
                border: .all(
                  color: isDark ? AppColors.strokeDark : AppColors.stroke,
                ),
              ),
              child: Text(
                DateFormat("dd MMM").format(eventDataModel.selectedDate),
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Container(
              padding: .all(8),
              decoration: BoxDecoration(
                color: isDark ? AppColors.backGroundDark : AppColors.backGround,
                borderRadius: .circular(8),
                border: .all(
                  color: isDark ? AppColors.strokeDark : AppColors.stroke,
                ),
              ),
              child: Row(
                spacing: 8,
                children: [
                  Expanded(
                    child: Text(
                      eventDataModel.title,
                      maxLines: 2,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: isDark
                            ? AppColors.mainTextColorDark
                            : AppColors.mainTextColor,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () async {
                      eventDataModel.isFavorite = !eventDataModel.isFavorite;
                      // data base
                      await FirestoreServices.updateDataFromFirestore(
                        eventDataModel,
                      );
                    },
                    child: eventDataModel.isFavorite
                        ? Assets.icons.selectedHeartIcn.svg(
                            colorFilter: ColorFilter.mode(
                              AppColors.primary,
                              BlendMode.srcIn,
                            ),
                          )
                        : Assets.icons.heartIcn.svg(
                            colorFilter: ColorFilter.mode(
                              AppColors.primary,
                              BlendMode.srcIn,
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
