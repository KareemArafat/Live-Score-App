import 'package:live_score_app/core/localization/translations.dart';
import 'package:flutter/material.dart';
import 'package:live_score_app/core/theme/app_padding.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_colors.dart';
import 'package:live_score_app/generated/app_styles.dart';

class SearchTextField extends StatelessWidget {
  const SearchTextField({
    super.key,
    required this.controller,
    required this.focusNode,
  });

  final TextEditingController controller;
  final FocusNode focusNode;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPadding.pageHorizontal(context),
      child: TextField(
        focusNode: focusNode,
        controller: controller,
        style: context.regular14White,
        cursorColor: AppColors.baseColor1,
        decoration: InputDecoration(
          isDense: true,
          filled: true,
          fillColor: Colors.white.withValues(alpha: 0.04),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 0,
          ),
          hintText: t.searchHint,
          hintStyle: context.regular14White,
          prefixIcon: Padding(
            padding: EdgeInsets.symmetric(horizontal: context.w(8)),
            child: Icon(
              Icons.search,
              size: context.sp(14),
              color: Colors.white,
            ),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(100),
            borderSide: BorderSide.none,
          ),
        ),
        onTapOutside: (event) {
          controller.clear();
          focusNode.unfocus();
        },
      ),
    );
  }
}
