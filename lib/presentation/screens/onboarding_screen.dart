import 'package:flutter/material.dart';
import 'package:therenewalengine/presentation/widgets/swipearrow.dart';
import '../../core/constant.dart';
import '../widgets/onboardingcont.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  final List<OnboardingItem> onboardingItems = const [
    OnboardingItem(
      title: 'Edison',
      body: 'Hello, I am Edison your renewal Flutt-er butt-ler .',
      imagePath: AppAssets.buttlerImg,
    ),
    OnboardingItem(
      title: 'Spiritual sphere',
      body:
          'Hello, I am your spiritual sphere, here to help you find balance and harmony.',
      imagePath: AppAssets.spiritImg,
    ),
    OnboardingItem(
      title: 'Physical sphere',
      body:
          'Hello, I am your physical sphere, ready to help you achieve your fitness goals.',
      imagePath: AppAssets.fiziImg,
    ),
    OnboardingItem(
      title: 'Mental sphere',
      body:
          'Hello, I am your mental sphere, here to support your personal growth.',
      imagePath: AppAssets.mentalImg,
    ),
    OnboardingItem(
      title: 'Social sphere',
      body:
          'Hello, I am your social sphere, ready to help you connect with others.',
      imagePath: AppAssets.socImg,
    ),
  ];

  void _goToLogin(BuildContext context) {
    Navigator.of(context).pushReplacementNamed('/login');
  }

  void _nextPage() {
    if (_currentIndex < onboardingItems.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    } else {
      _goToLogin(context);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: onboardingItems.length,
                onPageChanged: (idx) => setState(() => _currentIndex = idx),
                itemBuilder: (context, index) {
                  final item = onboardingItems[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: OnboardingContent(item: item),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 30.0,
                vertical: 25.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  onboardingItems.length,
                  (i) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 4.0),
                    width: _currentIndex == i ? 18 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: _currentIndex == i
                          ? Theme.of(context).primaryColor
                          : Colors.grey[300],
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ),
            if (_currentIndex == onboardingItems.length - 1)
              Padding(
                padding: const EdgeInsets.only(bottom: 24.0),
                child: ElevatedButton(
                  onPressed: () => _goToLogin(context),
                  child: const Text('Go to Login'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
