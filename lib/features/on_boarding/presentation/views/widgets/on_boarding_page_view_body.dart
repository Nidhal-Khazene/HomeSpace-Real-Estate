import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/features/auth/presentation/views/login_view.dart';
import 'package:home_space/features/on_boarding/presentation/manager/on_boarding_cubit/on_boarding_cubit.dart';
import 'package:home_space/features/on_boarding/presentation/manager/on_boarding_cubit/on_boarding_state.dart';
import 'package:home_space/features/on_boarding/presentation/views/widgets/on_boarding_page_view_header.dart';
import 'package:home_space/features/on_boarding/presentation/views/widgets/on_boarding_pages_section.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/widgets/custom_button.dart';

class OnBoardingPageViewBody extends StatefulWidget {
  const OnBoardingPageViewBody({super.key});

  @override
  State<OnBoardingPageViewBody> createState() => _OnBoardingPageViewBodyState();
}

class _OnBoardingPageViewBodyState extends State<OnBoardingPageViewBody> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController()..addListener(_onPageChanged);
  }

  void _onPageChanged() {
    final page = _pageController.page?.round();
    if (page != null && mounted) {
      context.read<OnBoardingCubit>().setCurrentPage(page);
    }
  }

  @override
  void dispose() {
    _pageController.removeListener(_onPageChanged);
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: 29.h,
        left: kHorizontalPadding.w,
        right: kHorizontalPadding.w,
        bottom: kBottomPadding.h,
      ),
      child: BlocBuilder<OnBoardingCubit, OnBoardingState>(
        buildWhen: (previous, current) => current is OnBoardingPageChanged,
        builder: (context, state) {
          final currentPage = state is OnBoardingPageChanged
              ? state.currentPage
              : context.read<OnBoardingCubit>().currentPage;
          return Column(
            children: [
              OnBoardingPageViewHeader(
                currentPage: currentPage,
                backPressed: () => _goToPreviousPage(currentPage),
              ),
              Expanded(
                child: OnBoardingPagesSection(pageController: _pageController),
              ),
              CustomButton(
                onTap: () {
                  if (currentPage == 4) {
                    Navigator.pushReplacementNamed(
                      context,
                      LoginView.routeName,
                    );
                  } else {
                    _goToNextPage(currentPage);
                  }
                },
                textContent: currentPage == 4 ? "Yes Notify, Me" : "Continue",
              ),
              SizedBox(height: 12.h),
              CustomButton(
                onTap: () {
                  if (currentPage == 4) {
                    Navigator.pushReplacementNamed(
                      context,
                      LoginView.routeName,
                    );
                  } else {
                    _goToNextPage(currentPage);
                  }
                },
                textContent: "Skip",
                textContentColor: AppColors.kPrimaryColor,
                backgroundColor: AppColors.kTransparentColor,
                borderColor: AppColors.kPrimaryColor,
              ),
            ],
          );
        },
      ),
    );
  }

  void _goToPreviousPage(int currentPage) {
    if (currentPage > 0) {
      _pageController.animateToPage(
        currentPage - 1,
        duration: const Duration(milliseconds: kMillisecondsDuration),
        curve: Curves.bounceInOut,
      );
    }
  }

  void _goToNextPage(int currentPage) {
    if (currentPage < 4) {
      _pageController.animateToPage(
        currentPage + 1,
        duration: const Duration(milliseconds: kMillisecondsDuration),
        curve: Curves.bounceInOut,
      );
    }
  }
}
