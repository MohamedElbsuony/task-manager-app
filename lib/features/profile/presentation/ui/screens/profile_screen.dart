import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task_manager/core/di/injection_container.dart';
import 'package:task_manager/core/localization/extention.dart';
import 'package:task_manager/core/localization/language_cubit.dart';
import 'package:task_manager/core/routing/services/auth_service.dart';
import 'package:task_manager/core/storage/storage_keys.dart';
import 'package:task_manager/core/storage/storage_service.dart';
import 'package:task_manager/core/theme/app_typography.dart';
import 'package:task_manager/core/theme/extensions/app_theme_extension.dart';
import 'package:task_manager/core/theme/palette/app_palette.dart';
import 'package:task_manager/core/theme/theme_cubit.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _userName = '';
  String _userEmail = '';
  String _userImage = '';

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
  }

  Future<void> _loadUserProfile() async {
    final name = await StorageService.shared.getString(StorageKeys.userName);
    final email = await StorageService.shared.getString(StorageKeys.userEmail);
    final image = await StorageService.shared.getString(StorageKeys.userImage);

    if (mounted) {
      setState(() {
        _userName = name ?? 'Emily Johnson';
        _userEmail = email ?? 'emily.johnson@x.dummyjson.com';
        _userImage = image ?? '...';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDarkMode ? Colors.grey[900] : AppPalette.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: isDarkMode ? Colors.grey[900] : AppPalette.white,
        elevation: 0,
        title: Text(
          context.l10n.language == "Language" ? "Profile" : "الملف الشخصي",
          style: context.textStyles.text3XlBold.copyWith(
            fontSize: 22.sp,
            color: isDarkMode ? AppPalette.white : context.colors.bgPrimary.normal.focused,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 24.h),
            
            // Profile Card
            Center(
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: context.colors.bgPrimary.normal.defaultColor,
                        width: 3.w,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(10),
                          blurRadius: 15.r,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: CircleAvatar(
                      radius: 54.r,
                      backgroundColor: context.colors.bgPrimary.normal.defaultColor.withAlpha(30),
                      backgroundImage: _userImage != '...' && _userImage.isNotEmpty
                          ? NetworkImage(_userImage)
                          : null,
                      child: _userImage == '...' || _userImage.isEmpty
                          ? Icon(
                              Icons.person_outline_rounded,
                              size: 48.r,
                              color: context.colors.bgPrimary.normal.defaultColor,
                            )
                          : null,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    _userName,
                    style: context.textStyles.text3XlBold.copyWith(
                      fontSize: 20.sp,
                      color: isDarkMode ? AppPalette.white : context.colors.bgPrimary.normal.focused,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    _userEmail,
                    style: context.textStyles.titleMedium?.copyWith(
                      fontSize: 13.sp,
                      color: isDarkMode ? Colors.grey[400] : context.colors.bgPrimary.normal.focused.withAlpha(160),
                    ),
                  ),
                ],
              ),
            ),
            
            SizedBox(height: 36.h),

            // Settings Section
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Container(
                decoration: BoxDecoration(
                  color: isDarkMode ? Colors.grey[850] : AppPalette.white,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: isDarkMode ? Colors.transparent : context.colors.bgPrimary.normal.focused.withAlpha(20),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(5),
                      blurRadius: 10.r,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Theme Switch Tile
                    BlocBuilder<ThemeCubit, ThemeMode>(
                      builder: (context, themeMode) {
                        final localDarkMode = themeMode == ThemeMode.dark;
                        return ListTile(
                          contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 6.h),
                          leading: Icon(
                            localDarkMode ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                            color: context.colors.bgPrimary.normal.defaultColor,
                          ),
                          title: Text(
                            context.l10n.language == "Language" ? "Dark Mode" : "الوضع المظلم",
                            style: context.textStyles.titleMedium?.copyWith(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w600,
                              color: isDarkMode ? AppPalette.white : context.colors.bgPrimary.normal.focused,
                            ),
                          ),
                          trailing: Switch.adaptive(
                            value: localDarkMode,
                            activeTrackColor: context.colors.bgPrimary.normal.defaultColor,
                            onChanged: (val) {
                              context.read<ThemeCubit>().toggleTheme();
                            },
                          ),
                        );
                      },
                    ),

                    const Divider(height: 1, indent: 20, endIndent: 20),

                    // Language Selector Tile
                    BlocBuilder<LanguageCubit, Locale>(
                      builder: (context, locale) {
                        final isArabic = locale.languageCode == 'ar';
                        return ListTile(
                          contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 6.h),
                          leading: Icon(
                            Icons.translate_rounded,
                            color: context.colors.bgPrimary.normal.defaultColor,
                          ),
                          title: Text(
                            context.l10n.language,
                            style: context.textStyles.titleMedium?.copyWith(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w600,
                              color: isDarkMode ? AppPalette.white : context.colors.bgPrimary.normal.focused,
                            ),
                          ),
                          trailing: Container(
                            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                            decoration: BoxDecoration(
                              color: context.colors.bgPrimary.normal.defaultColor.withAlpha(20),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Text(
                              isArabic ? context.l10n.arabic : context.l10n.english,
                              style: context.textStyles.titleMedium?.copyWith(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.bold,
                                color: context.colors.bgPrimary.normal.defaultColor,
                              ),
                            ),
                          ),
                          onTap: () {
                            final nextLang = isArabic ? 'en' : 'ar';
                            context.read<LanguageCubit>().changeLanguage(nextLang);
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 24.h),

            // Logout Section
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Container(
                decoration: BoxDecoration(
                  color: isDarkMode ? Colors.grey[850] : AppPalette.white,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: isDarkMode ? Colors.transparent : context.colors.bgPrimary.normal.focused.withAlpha(20),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(5),
                      blurRadius: 10.r,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ListTile(
                  contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 6.h),
                  leading: const Icon(
                    Icons.logout_rounded,
                    color: Colors.red,
                  ),
                  title: Text(
                    context.l10n.logout,
                    style: context.textStyles.titleMedium?.copyWith(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.red,
                    ),
                  ),
                  onTap: () async {
                    await sl<AuthService>().logout();
                  },
                ),
              ),
            ),

            SizedBox(height: 36.h),
          ],
        ),
      ),
    );
  }
}