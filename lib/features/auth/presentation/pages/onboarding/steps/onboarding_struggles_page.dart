import 'package:flutter/material.dart';
import 'package:zoom_boom/core/services/analytics/posthog/analytics_events.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';
import 'package:zoom_boom/features/app/app_runner/pages/dependencies_scope.dart';

class OnboardingStrugglesPage extends StatefulWidget {
  final VoidCallback onNext;
  final Map<int, String>? selectedAnswers;
  final Map<int, String>? Function()? getSelectedAnswers;

  const OnboardingStrugglesPage({
    required this.onNext,
    super.key,
    this.selectedAnswers,
    this.getSelectedAnswers,
  });

  @override
  State<OnboardingStrugglesPage> createState() => _OnboardingStrugglesPageState();
}

class _OnboardingStrugglesPageState extends State<OnboardingStrugglesPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;

  List<String> _selectedStruggles = [];
  String _displayText = '';
  int _textIndex = 0;
  late String _currentStruggle;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final mixpanel = DependenciesScope.of(context).analyticsReporter;
      mixpanel.logEvent(event: const OnBoardingStrugglesPageVisited());
    });
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInCubic),
    );

    _scaleAnimation = Tween<double>(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    _prepareSelectedStruggles();
  }

  void _prepareSelectedStruggles() {
    var answers = widget.selectedAnswers;
    if (widget.getSelectedAnswers != null) {
      answers = widget.getSelectedAnswers!();
    }

    if (answers != null && answers.isNotEmpty) {
      final strugglesSet = <String>{};
      for (final entry in answers.entries) {
        final value = entry.value;
        strugglesSet.add(value);
      }
      _selectedStruggles = strugglesSet.toList();
    } else {
      _selectedStruggles = [
        'more views?',
        'more likes?',
        'more comments?',
        'more followers?',
        'more sales?',
      ];
    }

    if (_selectedStruggles.isEmpty) {
      widget.onNext();
      return;
    }

    _startAnimations();
  }

  Future<void> _startAnimations() async {
    for (var i = 0; i < _selectedStruggles.length; i++) {
      setState(() {
        _currentStruggle =
            _selectedStruggles[i].replaceFirst(RegExp('getting ', caseSensitive: false), '');
        _displayText = '';
        _textIndex = 0;
      });

      while (_textIndex < _currentStruggle.length) {
        if (mounted) {
          setState(() {
            _displayText += _currentStruggle[_textIndex];
            _textIndex++;
          });
        }
      }

      await _controller.forward();

      await Future<void>.delayed(const Duration(milliseconds: 1000));

      _controller.reset();
    }

    widget.onNext();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_selectedStruggles.isEmpty) {
      return const SafeArea(
        child: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return SafeArea(
      child: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Opacity(
              opacity: _fadeAnimation.value,
              child: Transform.scale(
                scale: _scaleAnimation.value,
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: AppFonts.semibold24(),
                    children: [
                      const TextSpan(
                        text: 'As you said, you struggle with \n',
                      ),
                      const TextSpan(
                        text: 'getting ',
                      ),
                      TextSpan(
                        text: _displayText.toLowerCase(),
                        style: AppFonts.heavy24(
                          color: AppColors.lightGreen,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      TextSpan(
                        text: _textIndex < _currentStruggle.length ? '_' : '',
                        style: AppFonts.heavy24(
                          color: AppColors.lightGreen,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
