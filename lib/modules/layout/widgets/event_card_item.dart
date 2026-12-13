import 'package:evently_app_c21/core/config/theme/app_colors.dart';
import 'package:evently_app_c21/core/firebase_utils/firestore_services.dart';
import 'package:evently_app_c21/core/gen/assets.gen.dart';
import 'package:evently_app_c21/data_source/category_data.dart';
import 'package:evently_app_c21/models/event_data_model.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class EventCardItem extends StatelessWidget {
  final EventDataModel eventDataModel;

  const EventCardItem({super.key, required this.eventDataModel});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 195,
      width: double.infinity,
      padding: .all(8),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: .circular(16),
        border: .all(color: AppColors.stroke),
        image: DecorationImage(
          image: AssetImage(
            CategoryData.getCategoryByID(eventDataModel.categoryID).image,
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
              color: Color(0xFFF0F0F0),
              borderRadius: .circular(8),
              border: .all(color: AppColors.stroke),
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
              color: Color(0xFFF0F0F0),
              borderRadius: .circular(8),
              border: .all(color: AppColors.stroke),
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
                      color: AppColors.mainTextColor,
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
    );
  }
}
