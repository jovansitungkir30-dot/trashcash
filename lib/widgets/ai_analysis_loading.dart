import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class AIAnalysisLoadingScreen extends StatefulWidget {
  const AIAnalysisLoadingScreen({Key? key}) : super(key: key);

  @override
  State<AIAnalysisLoadingScreen> createState() =>
      _AIAnalysisLoadingScreenState();
}

class _AIAnalysisLoadingScreenState extends State<AIAnalysisLoadingScreen>
    with TickerProviderStateMixin {
  late AnimationController _textController;
  late Animation<double> _textOpacity;

  int _currentTextIndex = 0;
  final List<String> _loadingTexts = [
    'Analyzing image...',
    'Detecting waste type...',
    'Estimating weight...',
    'Finding the best price...',
    'Generating recommendations...',
  ];

  @override
  void initState() {
    super.initState();

    _textController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _textOpacity = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _textController,
      curve: Curves.easeInOut,
    ));

    _startTextAnimation();
  }

  void _startTextAnimation() {
    _textController.forward().then((_) {
      Future.delayed(const Duration(milliseconds: 1200), () {
        if (mounted) {
          _textController.reverse().then((_) {
            if (mounted) {
              setState(() {
                _currentTextIndex =
                    (_currentTextIndex + 1) % _loadingTexts.length;
              });
              _startTextAnimation();
            }
          });
        }
      });
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.6,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Lottie Animation
          SizedBox(
            width: 200,
            height: 200,
            child: Lottie.asset(
              'Animation - 1751785999942.json',
              fit: BoxFit.contain,
              repeat: true,
              errorBuilder: (context, error, stackTrace) {
                // Fallback animation if Lottie fails
                return Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.green[50],
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
                      strokeWidth: 3,
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 32),

          // AI Analysis Title
          const Text(
            'TrashCash AI',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A4D2E),
            ),
          ),

          const SizedBox(height: 8),

          // Animated loading text
          AnimatedBuilder(
            animation: _textOpacity,
            builder: (context, child) {
              return Opacity(
                opacity: _textOpacity.value,
                child: Text(
                  _loadingTexts[_currentTextIndex],
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                  textAlign: TextAlign.center,
                ),
              );
            },
          ),

          const SizedBox(height: 32),

          // Progress indicator dots
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(3, (index) {
              return AnimatedContainer(
                duration: Duration(milliseconds: 300 + (index * 100)),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.3 + (index * 0.2)),
                  shape: BoxShape.circle,
                ),
              );
            }),
          ),

          const SizedBox(height: 32),

          // Fun fact section
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 32),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.green[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.green[200]!),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(Icons.lightbulb, color: Colors.green[600], size: 20),
                    const SizedBox(width: 8),
                    const Text(
                      'Did you know?',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'TrashCash AI can identify more than 50 types of waste and estimate prices based on current market conditions!',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
