import 'package:exam_app/core/theme/app_colors.dart';
import 'package:exam_app/features/exams/presentation/style/exam_text_styles.dart';
import 'package:flutter/material.dart';

enum SelectionMode { single, multiple }

/// Answer list for both question types. The parent owns the selection.
class ChooseAnswerWidget extends StatelessWidget {
  const ChooseAnswerWidget({
    super.key,
    required this.options,
    required this.selected,
    required this.onChanged,
    this.mode = SelectionMode.single,
  });

  final List<String> options;
  final Set<int> selected; // indexes of the chosen options
  final ValueChanged<Set<int>> onChanged;
  final SelectionMode mode;

  void _select(int index) {
    if (mode == SelectionMode.single) {
      onChanged({index});
      return;
    }
    final next = Set<int>.of(selected);
    if (!next.remove(index)) next.add(index);
    onChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < options.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: _AnswerTile(
              label: options[i],
              isSelected: selected.contains(i),
              mode: mode,
              onTap: () => _select(i),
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
        color: isSelected ? AppColors.primaryColor : AppColors.whiteColor,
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
                  child: Text(label, style: ExamTextStyles.option),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}