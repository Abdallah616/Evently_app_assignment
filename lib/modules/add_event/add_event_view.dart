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
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class AddEventView extends StatefulWidget {
  const AddEventView({super.key});

  @override
  State<AddEventView> createState() => _AddEventViewState();
}

class _AddEventViewState extends State<AddEventView> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  DateTime? selectedDateTime;
  TimeOfDay? selectedTime;

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final settingsProvider = Provider.of<SettingsProvider>(context);
    final isDark = settingsProvider.isDark();

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: AppArrowBackWidget(),
        title: Text(
          AppStrings.addEvent,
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

                Column(
                  spacing: 8,
                  crossAxisAlignment: .start,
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
                        if (value == null || value.isEmpty) {
                          return AppStrings.titleRequired;
                        }
                        return null;
                      },
                    ),
                  ],
                ).setHorizontalPadding(context, 20, enableMediaQuery: false),
                Column(
                  spacing: 8,
                  crossAxisAlignment: .start,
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
                        if (value == null || value.isEmpty) {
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
                    Spacer(),
                    Bounceable(
                      onTap: () {
                        showDatePicker(
                          context: context,
                          firstDate: DateTime.now(),
                          lastDate: DateTime.now().add(Duration(days: 765)),
                        ).then((value) {
                          setState(() {
                            selectedDateTime = value;
                          });
                        });
                      },
                      child: Text(
                        selectedDateTime == null
                            ? AppStrings.chooseDate
                            : DateFormat("dd MMM yyyy")
                                  .format(selectedDateTime!),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.primaryColor,
                          decoration: .underline,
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
                    Spacer(),
                    Bounceable(
                      onTap: () {
                        showTimePicker(
                          context: context,
                          initialTime: TimeOfDay.now(),
                        ).then((value) {
                          setState(() {
                            selectedTime = value;
                          });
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
                          decoration: .underline,
                          decorationColor: theme.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ).setHorizontalPadding(context, 20, enableMediaQuery: false),

                /// Button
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
                      var data = EventDataModel(
                        categoryID: CategoryData.categories[selectedIndex].id,
                        title: _titleController.text,
                        description: _descriptionController.text,
                        selectedDate: combinedDateTime,
                      );

                      EasyLoading.show();
                      FirestoreServices.addNewEvent(data).then((value) {
                        if (value) {
                          EasyLoading.dismiss();
                          SnackBarService.showSuccessMessage(
                            AppStrings.eventAddedSuccess,
                          );
                          navigatorKey.currentState!.pop();
                        } else {
                          EasyLoading.dismiss();
                          SnackBarService.showErrorMessage(
                            AppStrings.failedToAddEvent,
                          );
                        }
                      });
                    }
                  },
                  child: Text(
                    AppStrings.addEvent,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: AppColors.white,
                    ),
                  ),
                ).setHorizontalPadding(context, 20, enableMediaQuery: false),
                SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void getDate() async {
    DateTime? currentDate = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 765)),
    );
  }
}
