import 'package:evently_app_c21/core/config/constants/app_strings.dart';
import 'package:evently_app_c21/core/config/theme/app_colors.dart';
import 'package:evently_app_c21/core/extension/padding_ext.dart';
import 'package:evently_app_c21/core/firebase_utils/firestore_services.dart';
import 'package:evently_app_c21/core/gen/assets.gen.dart';
import 'package:evently_app_c21/core/services/snackbar_service.dart';
import 'package:evently_app_c21/core/widgets/app_arrow_back_widget.dart';
import 'package:evently_app_c21/core/widgets/app_button_widget.dart';
import 'package:evently_app_c21/core/widgets/app_text_form_field.dart';
import 'package:evently_app_c21/data_source/category_data.dart';
import 'package:evently_app_c21/main.dart';
import 'package:evently_app_c21/models/event_data_model.dart';
import 'package:evently_app_c21/modules/add_event/widgets/tab_item.dart';
import 'package:evently_app_c21/provider/settings_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EditEventView extends StatefulWidget {
  final EventDataModel eventDataModel;

  const EditEventView({super.key, required this.eventDataModel});

  @override
  State<EditEventView> createState() => _EditEventViewState();
}

class _EditEventViewState extends State<EditEventView> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;

  DateTime? selectedDateTime;
  TimeOfDay? selectedTime;
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.eventDataModel.title);
    _descriptionController = TextEditingController(
      text: widget.eventDataModel.description,
    );

    final categoryIndex = CategoryData.categories.indexWhere(
      (category) => category.id == widget.eventDataModel.categoryID,
    );
    selectedIndex = categoryIndex != -1 ? categoryIndex : 0;

    selectedDateTime = widget.eventDataModel.selectedDate;
    selectedTime = TimeOfDay.fromDateTime(widget.eventDataModel.selectedDate);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = Provider.of<SettingsProvider>(context);
    final isDark = provider.isDark();

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: AppArrowBackWidget(),
        title: Text(
          AppStrings.editEvent,
          style: theme.textTheme.titleMedium?.copyWith(
            color: isDark
                ? AppColors.mainTextColorDark
                : AppColors.mainTextColor,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              spacing: 16,
              children: [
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
                        isDark
                            ? CategoryData.categories[selectedIndex].imageDark
                            : CategoryData.categories[selectedIndex].image,
                      ),
                    ),
                  ),
                ).setHorizontalPadding(context, 20, enableMediaQuery: false),

                DefaultTabController(
                  length: CategoryData.categories.length,
                  initialIndex: selectedIndex,
                  child: TabBar(
                    onTap: (index) {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    overlayColor: WidgetStateProperty.all(Colors.transparent),
                    isScrollable: true,
                    tabAlignment: TabAlignment.start,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    labelPadding: const EdgeInsets.symmetric(horizontal: 4),
                    dividerHeight: 0,
                    indicator: const BoxDecoration(),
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

                Column(
                  spacing: 8,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: isDark
                            ? AppColors.mainTextColorDark
                            : AppColors.mainTextColor,
                      ),
                    ),
                    AppTextFormField(
                      controller: _titleController,
                      hintText: AppStrings.eventTitleHint,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return AppStrings.titleRequired;
                        }
                        return null;
                      },
                    ),
                  ],
                ).setHorizontalPadding(context, 20, enableMediaQuery: false),

                Column(
                  spacing: 8,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.description,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: isDark
                            ? AppColors.mainTextColorDark
                            : AppColors.mainTextColor,
                      ),
                    ),
                    AppTextFormField(
                      controller: _descriptionController,
                      maxLines: 5,
                      hintText: AppStrings.eventDescriptionHint,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return AppStrings.descriptionRequired;
                        }
                        return null;
                      },
                    ),
                  ],
                ).setHorizontalPadding(context, 20, enableMediaQuery: false),

                Row(
                  spacing: 8,
                  children: [
                    isDark
                        ? Assets.icons.calendarDark.svg(height: 24, width: 24)
                        : Assets.icons.calendarLight.svg(height: 24, width: 24),
                    Text(
                      AppStrings.eventDate,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: isDark
                            ? AppColors.mainTextColorDark
                            : AppColors.mainTextColor,
                      ),
                    ),
                    const Spacer(),
                    Bounceable(
                      onTap: () {
                        final now = DateTime.now();
                        final initial = selectedDateTime ?? now;
                        final firstDate = initial.isBefore(now) ? initial : now;

                        showDatePicker(
                          context: context,
                          initialDate: initial,
                          firstDate: firstDate,
                          lastDate: now.add(const Duration(days: 765)),
                        ).then((value) {
                          if (value != null) {
                            setState(() {
                              selectedDateTime = value;
                            });
                          }
                        });
                      },
                      child: Text(
                        selectedDateTime == null
                            ? AppStrings.chooseDate
                            : DateFormat("MMM dd, yyyy")
                                  .format(selectedDateTime!),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.primaryColor,
                          decoration: TextDecoration.underline,
                          decorationColor: theme.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ).setHorizontalPadding(context, 20, enableMediaQuery: false),

                Row(
                  spacing: 8,
                  children: [
                    isDark
                        ? Assets.icons.clockDark.svg(height: 24, width: 24)
                        : Assets.icons.clockLight.svg(height: 24, width: 24),
                    Text(
                      AppStrings.eventTime,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: isDark
                            ? AppColors.mainTextColorDark
                            : AppColors.mainTextColor,
                      ),
                    ),
                    const Spacer(),
                    Bounceable(
                      onTap: () {
                        showTimePicker(
                          context: context,
                          initialTime: selectedTime ?? TimeOfDay.now(),
                        ).then((value) {
                          if (value != null) {
                            setState(() {
                              selectedTime = value;
                            });
                          }
                        });
                      },
                      child: Text(
                        selectedTime == null
                            ? AppStrings.chooseTime
                            : DateFormat("hh:mm a").format(
                                DateTime(
                                  2000,
                                  1,
                                  1,
                                  selectedTime!.hour,
                                  selectedTime!.minute,
                                ),
                              ),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.primaryColor,
                          decoration: TextDecoration.underline,
                          decorationColor: theme.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ).setHorizontalPadding(context, 20, enableMediaQuery: false),

                AppButtonWidget(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      if (selectedDateTime == null || selectedTime == null) {
                        SnackBarService.showWarningMessage(
                          AppStrings.pleaseSelectDateAndTime,
                        );
                        return;
                      }

                      final combinedDateTime = DateTime(
                        selectedDateTime!.year,
                        selectedDateTime!.month,
                        selectedDateTime!.day,
                        selectedTime!.hour,
                        selectedTime!.minute,
                      );

                      final updatedEvent = EventDataModel(
                        eventID: widget.eventDataModel.eventID,
                        userID:
                            widget.eventDataModel.userID ??
                            FirebaseAuth.instance.currentUser?.uid,
                        categoryID: CategoryData.categories[selectedIndex].id,
                        title: _titleController.text.trim(),
                        description: _descriptionController.text.trim(),
                        selectedDate: combinedDateTime,
                        isFavorite: widget.eventDataModel.isFavorite,
                      );

                      EasyLoading.show();
                      FirestoreServices.updateDataFromFirestore(updatedEvent)
                          .then((value) {
                            EasyLoading.dismiss();
                            if (value) {
                              SnackBarService.showSuccessMessage(
                                AppStrings.eventUpdatedSuccess,
                              );
                              navigatorKey.currentState!.pop(updatedEvent);
                            } else {
                              SnackBarService.showErrorMessage(
                                AppStrings.failedToUpdateEvent,
                              );
                            }
                          });
                    }
                  },
                  child: Text(
                    AppStrings.updateEvent,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: AppColors.white,
                    ),
                  ),
                ).setHorizontalPadding(context, 20, enableMediaQuery: false),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
