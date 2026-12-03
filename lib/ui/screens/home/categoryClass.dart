import 'package:evantly_app/core/utiles/app_images.dart';
import 'package:flutter/material.dart';

class CategoryClass {
  int id ;
  String nameAr ;
  String nameEn ;
  String imageDark;
  String imageLight;
  IconData icon;

  CategoryClass({
    required this.id,required this.nameAr ,required this.nameEn ,
    required this.imageLight,
    required this.imageDark, required this.icon
});
  static List<CategoryClass> getAllCategories() {
    return [
      CategoryClass(
        id: 0,
        nameAr: 'الكل',
        nameEn: 'All',
        imageLight: '',
        imageDark: '',
        icon: Icons.grid_view_outlined,
      ),
      CategoryClass(
        id: 1,
        nameAr: 'رياضة',
        nameEn: 'Sport',
        imageLight: AppImages.sportsImageLight,
        imageDark: AppImages.sportsImageDark,
        icon: Icons.directions_bike_outlined,
      ),
      CategoryClass(
        id: 2,
        nameAr: 'عيد الميلاد',
        nameEn: 'Birthday',
        imageLight: AppImages.birthDayImageLight,
        imageDark: AppImages.birthDayImageDark,
        icon: Icons.cake,
      ),
      CategoryClass(
        id: 3,
        nameAr: 'اجتماع',
        nameEn: 'Meeting',
        imageLight: AppImages.meetingImageLight,
        imageDark: AppImages.meetingsImageDark,
        icon: Icons.laptop_mac,
      ),
      CategoryClass(
        id: 4,
        nameAr: 'معرض',
        nameEn: 'Exhibition',
        imageLight: AppImages.exhibitionImageLight,
        imageDark: AppImages.exhibitionImageDark,
        icon: Icons.menu_book_rounded,
      ),
      CategoryClass(
        id: 5,
        nameAr: 'نادي الكتاب',
        nameEn: 'Book Club',
        imageLight: AppImages.bookClubImageLight,
        imageDark: AppImages.bookClubImageDark,
        icon: Icons.book_outlined,
      ),
    ];
  }

  static List<CategoryClass> getCategories()=> getAllCategories().sublist(1);
  String getCategoryName(String languageCode)=> languageCode=='ar' ? nameAr :nameEn;
  String getCategoryImage(bool isDark)=> isDark? imageDark :imageLight;
}