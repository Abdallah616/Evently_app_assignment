import 'package:evently_app_c21/core/config/constants/app_strings.dart';
import 'package:evently_app_c21/core/config/routing/app_routing_name.dart';
import 'package:evently_app_c21/core/config/theme/app_colors.dart';
import 'package:evently_app_c21/core/extension/padding_ext.dart';
import 'package:evently_app_c21/core/firebase_utils/firestore_services.dart';
import 'package:evently_app_c21/core/gen/assets.gen.dart';
import 'package:evently_app_c21/core/services/snackbar_service.dart';
import 'package:evently_app_c21/core/widgets/app_arrow_back_widget.dart';
import 'package:evently_app_c21/data_source/category_data.dart';
import 'package:evently_app_c21/main.dart';
import 'package:evently_app_c21/models/event_data_model.dart';
import 'package:evently_app_c21/provider/settings_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EventDetailsView extends StatefulWidget {
  final EventDataModel eventDataModel;

  const EventDetailsView({super.key, required this.eventDataModel});

  @override
  State<EventDetailsView> createState() => _EventDetailsViewState();
}

class _EventDetailsViewState extends State<EventDetailsView> {
  late EventDataModel _event;

  @override
  void initState() {
    super.initState();
    _event = widget.eventDataModel;
  }

  Future<void> _onEditTap() async {
    final updatedEvent = await Navigator.pushNamed(
      context,
      AppRoutingNames.editEvent,
      arguments: _event,
    );

    if (updatedEvent is EventDataModel && mounted) {
      setState(() {
        _event = updatedEvent;
      });
    }
  }

  Future<void> _onDeleteTap(bool isDark, ThemeData theme) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: isDark ? AppColors.backGroundDark : AppColors.white,
        title: Text(
          AppStrings.deleteEvent,
          style: theme.textTheme.titleMedium?.copyWith(
            color: isDark
                ? AppColors.mainTextColorDark
                : AppColors.mainTextColor,
          ),
        ),
        content: Text(
          AppStrings.deleteEventConfirmation,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: isDark
                ? AppColors.mainTextColorDark
                : AppColors.mainTextColor,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(
              AppStrings.cancel,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: isDark
                    ? AppColors.mainTextColorDark
                    : AppColors.mainTextColor,
              ),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(AppStrings.delete, style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm != true || _event.eventID == null) return;

    EasyLoading.show();
    final success = await FirestoreServices.deleteDataFromFirestore(
      _event.eventID!,
    );
    EasyLoading.dismiss();

    if (success) {
      SnackBarService.showSuccessMessage(AppStrings.eventDeletedSuccess);
      navigatorKey.currentState!.pop();
    } else {
      SnackBarService.showErrorMessage(AppStrings.failedToDeleteEvent);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = Provider.of<SettingsProvider>(context);
    final isDark = provider.isDark();
    final category = CategoryData.categories.firstWhere(
      (item) => item.id == _event.categoryID,
      orElse: () => CategoryData.categories.first,
    );

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: AppArrowBackWidget(),
        title: Text(
          AppStrings.eventDetails,
          style: theme.textTheme.titleMedium?.copyWith(
            color: isDark
                ? AppColors.mainTextColorDark
                : AppColors.mainTextColor,
          ),
        ),
        actions: [
          Bounceable(
            onTap: _onEditTap,
            child: Container(
              width: 34,
              height: 34,
              padding: .all(4),
              decoration: BoxDecoration(
                color: isDark ? AppColors.backGroundDark : AppColors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: isDark ? AppColors.strokeDark : AppColors.stroke,
                ),
              ),
              child: isDark
                  ? Assets.icons.editDark.svg(height: 24, width: 24)
                  : Assets.icons.editLight.svg(height: 24, width: 24),
            ),
          ),
          const SizedBox(width: 8),
          Bounceable(
            onTap: () => _onDeleteTap(isDark, theme),
            child: Container(
              width: 34,
              height: 34,
              padding: .all(4),
              decoration: BoxDecoration(
                color: isDark ? AppColors.backGroundDark : AppColors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: isDark ? AppColors.strokeDark : AppColors.stroke,
                ),
              ),
              child: isDark
                  ? Assets.icons.deleteDark.svg(height: 24, width: 24)
                  : Assets.icons.deleteLight.svg(height: 24, width: 24),
            ),
          ),
          const SizedBox(width: 20),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 16,
            children: [
              const SizedBox(height: 4),

              Container(
                height: 195,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: isDark ? AppColors.backGroundDark : AppColors.white,
                  border: Border.all(
                    color: isDark ? AppColors.strokeDark : AppColors.stroke,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(
                    image: AssetImage(
                      isDark ? category.imageDark : category.image,
                    ),
                  ),
                ),
              ),

              Text(
                _event.title,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: isDark
                      ? AppColors.mainTextColorDark
                      : AppColors.mainTextColor,
                ),
              ),

              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.backGroundDark : AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isDark ? AppColors.strokeDark : AppColors.stroke,
                  ),
                ),
                child: Row(
                  spacing: 12,
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      padding: .all(10),
                      decoration: BoxDecoration(
                        color: isDark
                            ? AppColors.backGroundDark
                            : AppColors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isDark
                              ? AppColors.strokeDark
                              : AppColors.stroke,
                        ),
                      ),
                      child: isDark
                          ? Assets.icons.calendarDark.svg(height: 24, width: 24)
                          : Assets.icons.calendarLight.svg(
                              height: 24,
                              width: 24,
                            ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 4,
                      children: [
                        Text(
                          DateFormat("dd MMMM").format(_event.selectedDate),
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: isDark
                                ? AppColors.mainTextColorDark
                                : AppColors.mainTextColor,
                          ),
                        ),
                        Text(
                          DateFormat("hh:mm a").format(_event.selectedDate),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: isDark
                                ? AppColors.secTextColorDark
                                : AppColors.secTextColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Text(
                AppStrings.description,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: isDark
                      ? AppColors.mainTextColorDark
                      : AppColors.mainTextColor,
                ),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.backGroundDark : AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isDark ? AppColors.strokeDark : AppColors.stroke,
                  ),
                ),
                child: Text(
                  _event.description,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: isDark
                        ? AppColors.mainTextColorDark
                        : AppColors.mainTextColor,
                    height: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ).setHorizontalPadding(context, 20, enableMediaQuery: false),
        ),
      ),
    );
  }
}
