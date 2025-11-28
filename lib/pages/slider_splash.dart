import 'dart:async';
import 'package:flutter/material.dart';

import '../service/auth_service.dart';
import 'home_screen.dart';
import 'login.dart';

class SliderSplashScreen extends StatefulWidget {
  const SliderSplashScreen({super.key});

  @override
  _SliderSplashScreenState createState() => _SliderSplashScreenState();
}

class _SliderSplashScreenState extends State<SliderSplashScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  List<String> images = [
    "assets/main page.png",
    "assets/ss 1.png",
    "assets/ss 2.png",
    "assets/ss 3.png"
  ];

  @override
  void initState() {
    super.initState();
    _startAutoSlide();
  }

  void _startAutoSlide() {
    Timer.periodic(Duration(seconds: 2), (Timer timer) {
      if (_currentPage < images.length - 1) {
        _currentPage++;
      } else {
        timer.cancel();
        _navigateToLogin();
      }
      _pageController.animateToPage(
        _currentPage,
        duration: Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
    });
  }

  void _navigateToLogin() async {
    final user = await AuthService.getSessionUser();
    if (user != null) {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const HomeScreen()));
    } else {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const LoginScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          double screenWidth = constraints.maxWidth;
          double screenHeight = constraints.maxHeight;

          return Stack(
            children: [
              // Responsive Sliding Images
              PageView.builder(
                controller: _pageController,
                itemCount: images.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  return Container(
                    width: screenWidth,
                    height: screenHeight,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(images[index]),
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ),

              // Dots Indicator (Responsive)
              Positioned(
                bottom: screenHeight * 0.08,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(images.length, (index) {
                    bool isActive = _currentPage == index;
                    return AnimatedContainer(
                      duration: Duration(milliseconds: 300),
                      margin:
                          EdgeInsets.symmetric(horizontal: screenWidth * 0.01),
                      width:
                          isActive ? screenWidth * 0.035 : screenWidth * 0.02,
                      height:
                          isActive ? screenWidth * 0.035 : screenWidth * 0.02,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isActive ? Colors.blue : Colors.grey,
                      ),
                    );
                  }),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
