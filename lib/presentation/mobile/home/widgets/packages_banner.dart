import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/helper/extensions/context_size.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/blocs/exports_blocs.dart';
import 'package:purity/presentation/mobile/home_layout.dart';

import '../../tutorial/tutorial_page.dart';

class PackagesBanner extends StatelessWidget {
  const PackagesBanner({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        if (state is LoadedState) {
          return state.banners.slider.isNotEmpty
              // ? AnimatedBanner(banners: state.banners)
              ? SliderBanner(banners: state.banners.slider)
              : const LocalBanner();
        }
        return const LocalBanner();
      },
    );
  }
}

class LocalBanner extends StatelessWidget {
  const LocalBanner({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        HomeLayoutState.current?.changeTab(1);
      },
      child: SizedBox(
        height: 200,
        width: context.width - 30,
        child: Image.asset(
          'assets/images/banner.png',
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}

class SliderBanner extends StatefulWidget {
  const SliderBanner({
    Key? key,
    required this.banners,
  }) : super(key: key);
  final List<dynamic> banners;

  @override
  State<SliderBanner> createState() => _SliderBannerState();
}

class _SliderBannerState extends State<SliderBanner> {
  late PageController pageController;
  int activePage = 0;
  @override
  void initState() {
    pageController = PageController(viewportFraction: 1);
    super.initState();
    Timer.periodic(const Duration(seconds: 6), (timer) {
      setState(() {
        if (activePage < widget.banners.length - 1) {
          activePage++;
        } else {
          activePage = 0;
        }
      });
      if (pageController.positions.isNotEmpty) {
        pageController.jumpToPage(activePage);
      }
    });
  }

  @override
  void setState(fn) {
    if (mounted) {
      super.setState(fn);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: context.width - 30,
          height: 200,
          child: PageView.builder(
              itemCount: widget.banners.length,
              pageSnapping: true,
              controller: pageController,
              onPageChanged: (page) {
                setState(() {
                  activePage = page;
                });
              },
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    if (index == 0) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const TutorialPage(),
                        ),
                      );
                    } else {
                      HomeLayoutState.current?.changeTab(1);
                    }
                  },
                  child: CachedNetworkImage(
                    imageUrl: widget.banners[index].image,
                    fit: BoxFit.contain,
                  ),
                );
              }),
        ),
        SizedBox(
          height: 20,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ...List.generate(
                widget.banners.length,
                (index) {
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeInOutCubic,
                    margin: const EdgeInsets.all(3),
                    width: activePage == index ? 10 : 8,
                    height: activePage == index ? 10 : 8,
                    decoration: BoxDecoration(
                      color: activePage == index
                          ? AppColors.roundedBordrColor
                          : AppColors.primaryColor,
                      shape: BoxShape.circle,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// class AnimatedBanner extends StatefulWidget {
//   const AnimatedBanner({
//     Key? key,
//     required this.banners,
//   }) : super(key: key);
//   final List<MyBanner> banners;

//   @override
//   State<AnimatedBanner> createState() => _AnimatedBannerState();
// }

// class _AnimatedBannerState extends State<AnimatedBanner> {
//   int i = 0;
//   @override
//   void initState() {
//     super.initState();
//     Timer.periodic(const Duration(seconds: 3), (timer) {
//       setState(() {
//         if (i < widget.banners.length - 1) {
//           i++;
//         } else {
//           i = 0;
//         }
//       });
//     });
//   }

//   @override
//   void setState(fn) {
//     if (mounted) {
//       super.setState(fn);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 190,
//       child:CachedNetworkImage(
                    // imageUrl: widget.banners[i].image),
//     );
//   }
// }
