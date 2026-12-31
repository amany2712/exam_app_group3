import 'package:exam_app/core/theme/app_colors.dart';
import 'package:exam_app/core/theme/app_text_theme.dart';
import 'package:exam_app/features/exams/domain/entities/get_all_questions_on_exam_entity.dart';
import 'package:flutter/material.dart';

enum SelectionMode { single, multiple }

// Question with its answers. The parent owns the selection.
class ChooseAnswerWidget extends StatelessWidget {
  const ChooseAnswerWidget({
    super.key,
    required this.question,
    required this.options,
    required this.selected,
    required this.onChanged,
    this.mode = SelectionMode.single,
  });

  final String question;
  final List<AnswerEntity> options;
  final Set<String> selected;
  final ValueChanged<Set<String>> onChanged;
  final SelectionMode mode;

  void _select(String answerKey) {
    if (mode == SelectionMode.single) {
      onChanged({answerKey});
      return;
    }

    final next = Set<String>.of(selected);

    if (!next.remove(answerKey)) {
      next.add(answerKey);
    }

    onChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(question, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 20),
        for (final option in options)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: _AnswerTile(
              label: option.answer,
              isSelected: selected.contains(option.key),
              mode: mode,
              onTap: () => _select(option.key),
            ),
          ),
      ],
    );
  }
}

class _AnswerTile extends StatelessWidget {
  const _AnswerTile({
    required this.label,
    required this.isSelected,
    required this.mode,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final SelectionMode mode;
  final VoidCallback onTap;

  IconData get _icon {
    if (mode == SelectionMode.single) {
      return isSelected
          ? Icons.radio_button_checked
          : Icons.radio_button_unchecked;
    }
    return isSelected ? Icons.check_box : Icons.check_box_outline_blank;
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      checked: isSelected,
      inMutuallyExclusiveGroup: mode == SelectionMode.single,
      child: Material(
        color: isSelected
            ? AppColors.primaryColor.withValues(alpha: 0.1)
            : AppColors.whiteColor,
        borderRadius: BorderRadius.circular(8),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            child: Row(
              children: [
                Icon(_icon, size: 22, color: AppColors.primaryColor),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(label, style: AppTextTheme.option),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}