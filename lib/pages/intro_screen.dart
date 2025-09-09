// lib/pages/intro_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:introduction_screen/introduction_screen.dart';

import '../cubits/intro/intro_cubit.dart';
import '../cubits/home/home_cubit.dart';
import '../utils/AppAssets.dart';
import '../utils/AppColors.dart';
import '../utils/AppStyle.dart';
import 'home_page.dart';

class IntroScreen extends StatelessWidget {
  static const routeName = 'introScreen';

  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return BlocProvider(
      create: (_) => IntroCubit()..requestPermissions(),
      child: BlocConsumer<IntroCubit, IntroState>(
        listener: (context, state) async {
          if (state is IntroLoaded) {
            // ✅ Init HomeCubit once permissions are granted
            await context.read<HomeCubit>().init();
          }
        },
        builder: (context, state) {
          return IntroductionScreen(
            globalBackgroundColor: Theme.of(context).secondaryHeaderColor,
            pages: [
              PageViewModel(
                title: "Track Your Journey",
                body:
                "We'll automatically detect your current location to start your route. Simply tap on the map to set your desired destination.",
                image: SvgPicture.asset(AppAssets.intro1),
                decoration: PageDecoration(
                  pageMargin: EdgeInsets.only(top: height * .15),
                  titleTextStyle: AppStyle.bold20PrimaryLight,
                  bodyTextStyle: AppStyle.bold16Black,
                ),
              ),
              PageViewModel(
                title: "Set Your Alarm Zone",
                body: "Define the exact distance from your destination",
                image: SvgPicture.asset(AppAssets.intro2),
                decoration: PageDecoration(
                  pageMargin: EdgeInsets.only(top: height * .15),
                  titleTextStyle: AppStyle.bold20PrimaryLight,
                  bodyTextStyle: AppStyle.bold16Black,
                ),
              ),
              PageViewModel(
                title: "Alert Zone",
                body: "To get a timely alert.",
                image: SvgPicture.asset(AppAssets.intro3),
                decoration: PageDecoration(
                  pageMargin: EdgeInsets.only(top: height * .15),
                  titleTextStyle: AppStyle.bold20PrimaryLight,
                  bodyTextStyle: AppStyle.bold16Black,
                ),
              ),
            ],
            onDone: () {
              if (state is IntroLoaded) {
                // ✅ Navigate only when permissions ready + HomeCubit.init() done
                Navigator.of(context).pushReplacementNamed(HomePage.routeName);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Waiting for permissions..."),
                  ),
                );
              }
            },
            showSkipButton: false,
            showBackButton: true,
            back: Icon(Icons.arrow_back,
                color: AppColors.primarylight, size: 30),
            next: Icon(Icons.arrow_forward_outlined,
                color: AppColors.primarylight, size: 30),
            done: Icon(Icons.arrow_forward_outlined,
                color: AppColors.primarylight, size: 30),
            curve: Curves.fastLinearToSlowEaseIn,
            dotsDecorator: DotsDecorator(
              size: const Size(10.0, 10.0),
              color: AppColors.primarylight,
              activeSize: const Size(22.0, 10.0),
              activeShape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25.0),
              ),
            ),
            dotsContainerDecorator: ShapeDecoration(
              color: AppColors.lightBlue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
          );
        },
      ),
    );
  }
}
