import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';

class OnboardingQuestion {
  final String id;
  final String question;
  final List<String> options;
  final bool isMultiSelect;
  final bool isTextInput;
  final int? correctIndex;

  OnboardingQuestion({
    required this.id,
    required this.question,
    required this.options,
    this.isMultiSelect = false,
    this.isTextInput = false,
    this.correctIndex,
  });

  factory OnboardingQuestion.fromJson(Map<String, dynamic> json) {
    return OnboardingQuestion(
      id: json['id'] as String,
      question: json['question'] as String,
      options: List<String>.from(json['options'] as Iterable<dynamic>),
      isMultiSelect: json['isMultiSelect'] as bool,
      isTextInput: json['isTextInput'] as bool? ?? false,
      correctIndex: json['correctIndex'] as int?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'question': question,
        'options': options,
        'isMultiSelect': isMultiSelect,
        'isTextInput': isTextInput,
        'correctIndex': correctIndex,
      };
}

class OnboardingQuestionsPage extends StatefulWidget {
  final OnboardingQuestion question;
  final VoidCallback onNext;
  final void Function(String questionId, Map<int, String> answer) onAnswered;
  final Map<int, String>? currentAnswer;

  const OnboardingQuestionsPage({
    required this.question,
    required this.onNext,
    required this.onAnswered,
    this.currentAnswer,
    super.key,
  });

  @override
  State<OnboardingQuestionsPage> createState() => _OnboardingQuestionsPageState();
}

class _OnboardingQuestionsPageState extends State<OnboardingQuestionsPage> {
  String? selectedOption;
  Set<String> selectedOptions = {};
  final Map<String, TextEditingController> _textControllers = {};
  final Map<String, FocusNode> _focusNodes = {};

  @override
  void initState() {
    super.initState();
    // Initialize with current answer if available
    if (widget.currentAnswer != null) {
      if (widget.question.isMultiSelect) {
        selectedOptions = widget.currentAnswer!.values.toSet();
      } else {
        selectedOption = widget.currentAnswer!.values.firstOrNull;
      }
    }

    // Initialize text controllers and focus nodes for text input fields
    if (widget.question.isTextInput) {
      for (final option in widget.question.options) {
        _textControllers[option] = TextEditingController();
        _focusNodes[option] = FocusNode();

        // Set initial values if available
        if (widget.currentAnswer != null) {
          final index = widget.question.options.indexOf(option);
          if (widget.currentAnswer!.containsKey(index)) {
            _textControllers[option]!.text = widget.currentAnswer![index]!;
          }
        }
      }
    }
  }

  @override
  void dispose() {
    for (final controller in _textControllers.values) {
      controller.dispose();
    }
    for (final focusNode in _focusNodes.values) {
      focusNode.dispose();
    }
    super.dispose();
  }

  void _updateTextAnswer() {
    final answer = <int, String>{};
    for (final entry in _textControllers.entries) {
      final index = widget.question.options.indexOf(entry.key);
      if (entry.value.text.isNotEmpty) {
        answer[index] = entry.value.text;
      }
    }
    widget.onAnswered(widget.question.id, answer);
  }

  @override
  Widget build(BuildContext context) {
    void selectOption(String optionValue) {
      final optionIndex = widget.question.options.indexOf(optionValue);
      final answer = {optionIndex: optionValue};
      if (widget.question.isMultiSelect) {
        setState(() {
          if (selectedOptions.contains(optionValue)) {
            selectedOptions.remove(optionValue);
          } else {
            selectedOptions.add(optionValue);
          }
        });

        final multiAnswer = {
          for (final value in selectedOptions) widget.question.options.indexOf(value): value,
        };

        widget.onAnswered(widget.question.id, multiAnswer);
      } else {
        setState(() {
          selectedOption = optionValue;
        });
        widget.onAnswered(widget.question.id, answer);
      }
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        children: [
          48.verticalSpace,
          Text(
            widget.question.question,
            textAlign: TextAlign.center,
            style: AppFonts.semibold24(),
          ),
          48.verticalSpace,

          // Text input fields
          if (widget.question.isTextInput) ...[
            ...widget.question.options.map((option) {
              return Container(
                margin: EdgeInsets.only(bottom: 16.h),
                child: TextField(
                  controller: _textControllers[option],
                  focusNode: _focusNodes[option],
                  style: AppFonts.medium16(),
                  decoration: InputDecoration(
                    labelText: option,
                    labelStyle: AppFonts.medium14(
                      color: AppColors.darkGrey,
                      font: AppFontFamily.poppins,
                    ),
                    filled: true,
                    fillColor: AppColors.deepPurple,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.r),
                      borderSide: const BorderSide(
                        color: AppColors.greyColor,
                        width: 1.5,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.r),
                      borderSide: const BorderSide(
                        color: AppColors.greyColor,
                        width: 1.5,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.r),
                      borderSide: const BorderSide(
                        color: AppColors.lightGreen,
                        width: 1.5,
                      ),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 16.h,
                    ),
                  ),
                  onChanged: (value) {
                    _updateTextAnswer();
                  },
                ),
              );
            }),
          ] else ...[
            // Regular option buttons
            ...widget.question.options.map((option) {
              final isSelected = widget.question.isMultiSelect
                  ? selectedOptions.contains(option)
                  : selectedOption == option;

              return Container(
                margin: EdgeInsets.only(bottom: 8.h),
                width: double.infinity,
                height: 50.h,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isSelected
                        ? AppColors.lightGreen.withValues(alpha: 0.2)
                        : AppColors.deepPurple,
                    foregroundColor: AppColors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                      side: BorderSide(
                        color: isSelected ? AppColors.boxShadowBase : AppColors.greyColor,
                        width: 1.5,
                      ),
                    ),
                  ),
                  onPressed: () => selectOption(option),
                  child: Text(
                    option,
                    style: AppFonts.medium16(
                      color: isSelected ? AppColors.lightGreen : AppColors.white,
                      font: AppFontFamily.poppins,
                    ),
                  ),
                ),
              );
            }),
          ],

          24.verticalSpace,
        ],
      ),
    );
  }
}
