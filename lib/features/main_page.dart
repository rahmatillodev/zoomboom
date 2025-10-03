import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:zoom_boom/core/navigation/routes.dart';
import 'package:zoom_boom/core/services/analytics/posthog/analytics_events.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';
import 'package:zoom_boom/features/app/app_runner/pages/dependencies_scope.dart';
import 'package:zoom_boom/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:zoom_boom/features/profile/presentation/pages/profile_page.dart';
import 'package:zoom_boom/features/projects/presentation/bloc/content_bloc.dart';
import 'package:zoom_boom/features/projects/presentation/pages/projects_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  List<Widget> get _pages => [const ProjectsPage(), const ProfilePage()];

  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(const ProfileEvent.getUserFromDB());
    context.read<ContentBloc>().add(const ContentEvent.getUserContents());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.almostBlack,
      body: SafeArea(
        child: PageView(
          controller: _pageController,
          physics: const NeverScrollableScrollPhysics(),
          children: [_pages[_selectedIndex]],
        ),
      ),
      floatingActionButton: Transform.translate(
        offset: Offset(0, 16.h),
        child: FloatingActionButton(
          backgroundColor: AppColors.transparent,
          elevation: 0,
          onPressed: () {
            final mixpanel = DependenciesScope.of(context).analyticsReporter;
            mixpanel.logEvent(event: const UploadPageFromFloatingButtonViewed());
            context.pushRoute(AppRoutes.uploadPage(context));
          },
          shape: const CircleBorder(),
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.lightGreen,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.lightGreen.withValues(alpha: 0.32),
                  blurRadius: 32,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Center(
              child: Icon(
                LucideIcons.folderUp400,
                size: 24.h,
                color: AppColors.almostBlack,
              ),
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        color: AppColors.almostBlack,
        shape: const CircularNotchedRectangle(),
        padding: EdgeInsets.only(top: 12.h),
        height: 80.h,
        notchMargin: 16.h,
        child: Theme(
          data: Theme.of(context).copyWith(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
          ),
          child: BottomNavigationBar(
            elevation: 0,
            currentIndex: _selectedIndex,
            onTap: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            backgroundColor: Colors.transparent,
            selectedItemColor: AppColors.lightGreen,
            unselectedItemColor: AppColors.greyText,
            selectedLabelStyle: AppFonts.medium12(font: AppFontFamily.poppins),
            unselectedLabelStyle: AppFonts.medium12(
              font: AppFontFamily.poppins,
            ),
            selectedIconTheme: IconThemeData(size: 24.h),
            unselectedIconTheme: IconThemeData(size: 24.h),
            items: [
              BottomNavigationBarItem(
                icon: Padding(
                  padding: EdgeInsets.only(bottom: 6.h),
                  child: const Icon(LucideIcons.wandSparkles600),
                ),
                label: 'Studio',
              ),
              BottomNavigationBarItem(
                icon: Padding(
                  padding: EdgeInsets.only(bottom: 6.h),
                  child: const Icon(LucideIcons.userCog600),
                ),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
