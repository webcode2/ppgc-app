import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int currentIndex = 0;

  final List<Map<String, String>> _onboardingData = [
    {
      'image': 'assets/boarding/boarding_1.png',
      'title': '',
      'subtitle': 'Your gateway to smart, efficient services.',
    },
    {
      'image': 'assets/boarding/boarding_2.png',
      'title': 'Discover how easy buying can be',
      'subtitle':
          'Browse available properties, explore payment options, and complete transactions effortlessly',
    },
    {
      'image': 'assets/boarding/boarding_3.png',
      'title': 'Book your perfect stay in one click',
      'subtitle':
          'Enjoy a seamless hotel booking experience with just a tap. Find the best stays at great prices!.',
    },
    {
      'image': 'assets/boarding/boarding_4.png',
      'title': 'Invest in your dream property effortlessly ',
      'subtitle':
          'Just one click is all it takes to start your investment journey.',
    },
  ];

  void _nextPage() async {
    if (currentIndex < _onboardingData.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isFirstLaunch', true);
      if (!mounted) return;
      context.go('/home'); // Redirect to index view after onboarding
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextButton(
              style: ButtonStyle(
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                backgroundColor: WidgetStatePropertyAll(Colors.grey),
                padding: WidgetStatePropertyAll(
                  EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                ),
              ),
              onPressed: () => Navigator.pushReplacementNamed(context, '/home'),
              child: const Text('Skip', style: TextStyle(fontSize: 16)),
            ),
          ),
        ],
      ),

      extendBody: true,
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            itemCount: _onboardingData.length,
            onPageChanged: (index) {
              setState(() {
                currentIndex = index;
              });
            },
            itemBuilder: (_, index) {
              final item = _onboardingData[index];
              final isFirstPage = index == 0;

              return Container(
                width: double.infinity,
                height: double.infinity,
                decoration:
                    isFirstPage
                        ? BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(item["image"]!),
                            fit: BoxFit.cover,
                          ),
                        )
                        : const BoxDecoration(color: Colors.white),
                child: Stack(
                  children: [
                    // Overlay for first page
                    if (isFirstPage)
                      Container(
                        decoration: BoxDecoration(color: Colors.black54),
                      ),

                    // Main content
                    SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child:
                            !isFirstPage
                                ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Padding(
                                      // TODO change the hard coded 160 to mediaQuery of 40% of the screen size
                                      padding: const EdgeInsets.fromLTRB(
                                        0,
                                        0,
                                        140,
                                        10,
                                      ),
                                      child: Text(
                                        item['title']!,
                                        style: theme.textTheme.headlineSmall
                                            ?.copyWith(
                                              fontWeight: FontWeight.bold,
                                              color:
                                                  isFirstPage
                                                      ? Colors.white
                                                      : Colors.black,
                                            ),
                                      ),
                                    ),
                                    const SizedBox(height: 12),

                                    Padding(
                                      padding: const EdgeInsets.only(
                                        bottom: 20,
                                        right: 50,
                                      ),
                                      child: Text(
                                        item['subtitle']!,
                                        textAlign: TextAlign.start,

                                        style: theme.textTheme.bodyMedium
                                            ?.copyWith(
                                              fontSize: 16,
                                              color:
                                                  isFirstPage
                                                      ? Colors.white70
                                                      : Colors.black54,
                                            ),
                                      ),
                                    ),

                                    if (!isFirstPage)
                                      Expanded(
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                          child: Image.asset(
                                            width: double.infinity,
                                            item['image']!,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    if (isFirstPage) const Spacer(),
                                  ],
                                )
                                : Center(
                                  child: Column(
                                    children: [
                                      Image.asset("assets/brand/logo.png"),
                                      Padding(padding: EdgeInsets.all(40)),
                                    ],
                                    mainAxisAlignment: MainAxisAlignment.center,
                                  ),
                                ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          Positioned(
            bottom: 40,
            left: 24,
            right: 24,
            child: Column(
              children: [
                SmoothPageIndicator(
                  controller: _controller,
                  count: _onboardingData.length,
                  effect: WormEffect(
                    activeDotColor: theme.primaryColor,
                    dotHeight: 10,
                    dotWidth: 10,
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  child: ElevatedButton(
                    onPressed: _nextPage,
                    style: ButtonStyle(
                      shape: WidgetStatePropertyAll(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                        ),
                      ),

                      padding: WidgetStatePropertyAll(
                        EdgeInsets.symmetric(horizontal: 50),
                      ),
                    ),
                    child: Text(
                      currentIndex == _onboardingData.length - 1
                          ? 'Get Started'
                          : 'Next',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
