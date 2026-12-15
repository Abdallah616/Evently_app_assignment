import 'package:evently_app_c21/core/config/routing/app_routing_name.dart';
import 'package:evently_app_c21/core/config/theme/app_colors.dart';
import 'package:evently_app_c21/core/extension/padding_ext.dart';
import 'package:evently_app_c21/core/firebase_utils/firestore_services.dart';
import 'package:evently_app_c21/core/services/snackbar_service.dart';
import 'package:evently_app_c21/core/widgets/app_arrow_back_widget.dart';
import 'package:evently_app_c21/data_source/category_data.dart';
import 'package:evently_app_c21/main.dart';
import 'package:evently_app_c21/models/event_data_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:intl/intl.dart';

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

  Future<void> _onDeleteTap() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Event"),
        content: const Text("Are you sure you want to delete this event?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Delete", style: TextStyle(color: Colors.red)),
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
      SnackBarService.showSuccessMessage("Event deleted successfully");
      navigatorKey.currentState!.pop();
    } else {
      SnackBarService.showErrorMessage("Failed to delete event");
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final category = CategoryData.categories.firstWhere(
      (item) => item.id == _event.categoryID,
      orElse: () => CategoryData.categories.first,
    );

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: const AppArrowBackWidget(),
        title: const Text("Event details"),
        actions: [
          Bounceable(
            onTap: _onEditTap,
            child: Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.stroke),
              ),
              child: Icon(
                Icons.edit_outlined,
                size: 18,
                color: theme.primaryColor,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Bounceable(
            onTap: _onDeleteTap,
            child: Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.stroke),
              ),
              child: const Icon(
                Icons.delete_outline,
                size: 18,
                color: Colors.red,
              ),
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

              /// Category Card
              Container(
                height: 195,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  border: Border.all(color: AppColors.stroke),
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(image: AssetImage(category.image)),
                ),
              ),

              /// Event Title
              Text(
                _event.title,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: AppColors.mainTextColor,
                  fontWeight: FontWeight.w600,
                ),
              ),

              /// Date & Time Card
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.stroke),
                ),
                child: Row(
                  spacing: 12,
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: theme.primaryColor.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.stroke),
                      ),
                      child: Icon(
                        Icons.edit_calendar_outlined,
                        color: theme.primaryColor,
                        size: 22,
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 4,
                      children: [
                        Text(
                          DateFormat("dd MMMM").format(_event.selectedDate),
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: AppColors.mainTextColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          DateFormat("hh:mm a").format(_event.selectedDate),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: AppColors.secTextColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              /// Description Section
              Text(
                "Description",
                style: theme.textTheme.titleMedium?.copyWith(
                  color: AppColors.mainTextColor,
                ),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.stroke),
                ),
                child: Text(
                  _event.description,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.mainTextColor,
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
