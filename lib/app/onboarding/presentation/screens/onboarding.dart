import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:niklaar/app/authentication/presentation/screens/select_country.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final PageController _pageController;
  int _currentIndex = 0;
  Timer? _autoAdvanceTimer;

  final List<_OnboardData> _pages = const [
    _OnboardData(
      title: 'Borderless Payments,\nInstant Transfers',
      subtitle:
          'Enjoy seamless money transfers and hassle-free transactions.',
      imageAsset: 'assets/images/user4.png',
    ),
    _OnboardData(
      title: 'Discover & Share the Best Deals',
      subtitle:
          'Explore amazing deals or share your own\nwith the community',
      imageAsset: 'assets/images/user3.png',
    ),
    _OnboardData(
      title: 'Unlock Exclusive\nDiscounts',
      subtitle:
          'Get more visibility and increase sales by listing on influencer pages on the discount market',
      imageAsset: 'assets/images/user2.png',
    ),
     _OnboardData(
      title: 'Build & Track Your\nCredit Score',
      subtitle:
          'Stay credible and trustworthy by shopping, reviewing, and engaging with deals.',
      imageAsset: 'assets/images/user1.png',
    ),
    _OnboardData(
      title: '',
      subtitle: '',
      imageAsset: 'assets/images/user1.png',
      isLast: true,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _startAutoAdvance();
  }

  @override
  void dispose() {
    _autoAdvanceTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _startAutoAdvance() {
    _autoAdvanceTimer?.cancel();
    _autoAdvanceTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_currentIndex < _pages.length - 1) {
        _pageController.nextPage(
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOut,
        );
      } else {
        timer.cancel();
      }
    });
  }

  void _resetAutoAdvanceTimer() {
    _autoAdvanceTimer?.cancel();
    _startAutoAdvance();
  }

  void _goToLastPage() {
    _autoAdvanceTimer?.cancel();
    _pageController.animateToPage(
      _pages.length - 1,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color topBlue = const Color(0xFF2DA4EC);
    final Color bottomBlue = const Color(0xFF113C7E);
    final EdgeInsets viewPadding = MediaQuery.of(context).padding;
    final double indicatorBottom = 72 + viewPadding.bottom;
    final double ctaBottom = 24 + viewPadding.bottom;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [topBlue, bottomBlue],
          ),
        ),
        child: SafeArea(
          top: true,
          bottom: false,
          child: Stack(
            children: [
            
              PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() => _currentIndex = index);
                  _resetAutoAdvanceTimer();
                },
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  final data = _pages[index];
                  return _OnboardingPage(
                    data: data,
                    topBlue: topBlue,
                    bottomBlue: bottomBlue,
                  );
                },
              ),

            
              if (_currentIndex != _pages.length - 1)
                Positioned(
                  right: 16,
                  top: 8,
                  child: TextButton(
                    onPressed: _goToLastPage,
                    child: const Text(
                      'SKIP',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

              
              Positioned(
                left: 0,
                right: 0,
                bottom: indicatorBottom,
                child: Center(
                  child: _PageIndicator(
                    count: _pages.length,
                    index: _currentIndex,
                    activeColor: const Color(0xFF1F4D92),
                    inactiveColor: const Color(0xFFA9DBF7),
                  ),
                ),
              ),

             
              if (_currentIndex == _pages.length - 1)
                Positioned(
                  left: 20,
                  right: 20,
                  bottom: ctaBottom,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: bottomBlue,
                            padding: const EdgeInsets.symmetric(
                              vertical: 16,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          onPressed: () {
                            Get.to(() => const SelectCountry());
                          },
                          child: const Text(
                            'Create an account',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      GestureDetector(
                        onTap: () {
                          Get.snackbar('Sign in', '');
                        },
                        child: const Text(
                          'Sign in',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  const _OnboardingPage({
    required this.data,
    required this.topBlue,
    required this.bottomBlue,
  });

  final _OnboardData data;
  final Color topBlue;
  final Color bottomBlue;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          children: [
          
            Positioned(
              left: 20,
              right: 20,
              top: 56,
              child: Align(
                alignment: Alignment.topCenter,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (data.isLast)
                      Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: SvgPicture.asset(
                          'assets/images/transparentlogo.svg',
                          width: 140,
                        ),
                      ),
                    if (!data.isLast)
                      Padding(
                        padding: const EdgeInsets.only(top: 24.0),
                        child: Text(
                          data.title,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.montserrat(
                            color: Colors.white,
                            fontSize: 30,
                            height: 1.2,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    if (!data.isLast) const SizedBox(height: 12),
                    if (!data.isLast)
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 360),
                        child: Text(
                          data.subtitle,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.montserrat(
                            color: Colors.white.withOpacity(0.95),
                            fontSize: 14,
                            height: 1.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            
            Positioned.fill(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Image.asset(
                  data.imageAsset,
                  width: constraints.maxWidth,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _PageIndicator extends StatelessWidget {
  const _PageIndicator({
    required this.count,
    required this.index,
    this.activeColor = Colors.white,
    this.inactiveColor,
  });
  final int count;
  final int index;
  final Color activeColor;
  final Color? inactiveColor;

  @override
  Widget build(BuildContext context) {
    final Color active = activeColor;
    final Color inactive = inactiveColor ?? Colors.white.withOpacity(0.6);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(count, (i) {
        final bool isActive = i == index;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 22 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: isActive ? active : inactive,
            borderRadius: BorderRadius.circular(8),
          ),
        );
      }),
    );
  }
}

class _OnboardData {
  const _OnboardData({
    required this.title,
    required this.subtitle,
    required this.imageAsset,
    this.isLast = false,
  });

  final String title;
  final String subtitle;
  final String imageAsset;
  final bool isLast;
}
