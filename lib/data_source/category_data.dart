import 'package:evently_app_c21/core/config/constants/app_strings.dart';
import 'package:evently_app_c21/core/gen/assets.gen.dart';
import 'package:evently_app_c21/models/category_model.dart';
import 'package:flutter/material.dart';

class CategoryData {
  static final List<CategoryModel> categories = [
    CategoryModel(
      id: "sports",
      title: AppStrings.sports,
      icon: Icons.motorcycle_rounded,
      image: Assets.images.sportImg.path,
      imageDark: Assets.images.sportDarkImg.path,
    ),
    CategoryModel(
      id: "book_club",
      title: AppStrings.bookClub,
      icon: Icons.menu_book_rounded,
      image: Assets.images.bookClubImg.path,
      imageDark: Assets.images.bookClubDarkImg.path,
    ),
    CategoryModel(
      id: "birthday",
      title: AppStrings.birthday,
      icon: Icons.cake_rounded,
      image: Assets.images.birthdayImg.path,
      imageDark: Assets.images.birthdayDarkImg.path,
    ),
    CategoryModel(
      id: "meeting",
      title: AppStrings.meeting,
      icon: Icons.meeting_room_rounded,
      image: Assets.images.meetingImg.path,
      imageDark: Assets.images.meetingDarkImg.path,
    ),
    CategoryModel(
      id: "exhibition",
      title: AppStrings.exhibition,
      icon: Icons.art_track_rounded,
      image: Assets.images.exhibitionImg.path,
      imageDark: Assets.images.exhibitionDarkImg.path,
    ),
  ];

  static CategoryModel getCategoryByID(String id) {
    return categories.firstWhere((category) => category.id == id);
  }
}
