
import 'package:expence_manager/styling/app_color.dart';
import 'package:expence_manager/styling/app_font_anybody.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppTextFormField extends StatefulWidget {
  final String? labelText;
  final String? subText;
  final String hintText;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final Widget? text;
  final bool readOnly;
  final bool obscure;
  final String? Function(String?)? validator;
  final int? maxLines;
  final int? minLines;
  final String? errorMaxLines;
  final TextInputType? keyboardType;
  final void Function()? onTap;
  final List<TextInputFormatter>? inputFormatters;
  final TextEditingController? controller;
  final EdgeInsets? contentPadding;
  final FocusNode? focusNode;
  final void Function(String?)? onFieldSubmitted;
  final int? maxLength;
  final TextCapitalization? textCapitalization;
  final EdgeInsets? padding;
  final bool? isVisible;
  final String obscuringCharacter;
  final Color? fillColor;
  final String? initialValue;


  const AppTextFormField({
    super.key,
    this.labelText,
    this.subText,
    required this.hintText,
    this.suffixIcon,
    this.prefixIcon,
    this.text,
    this.readOnly = false,
    this.obscure = false,
    this.validator,
    this.maxLines = 1,
    this.minLines,
    this.errorMaxLines,
    this.keyboardType,
    this.onTap,
    this.inputFormatters,
    this.controller,
    this.contentPadding,
    this.focusNode,
    this.onFieldSubmitted,
    this.maxLength,
    this.textCapitalization = TextCapitalization.none,
    this.padding,
    this.isVisible,
    this.obscuringCharacter = '•',
    this.fillColor,
    this.initialValue,
  });

  @override
  State<AppTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<AppTextFormField> {
  late FocusNode _focusNode;
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ?? FocusNode();
    _controller = widget.controller ?? TextEditingController();

    _focusNode.addListener(() {
      setState(() {});
    });
    _controller.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    if (widget.focusNode == null) _focusNode.dispose();
    if (widget.controller == null) _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isFocused = _focusNode.hasFocus;
    final bool hasText = _controller.text.isNotEmpty;

    return Padding(
      padding: widget.padding ?? const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            
            style: w400_16a(color: AppColor.primaryColor),
            controller: _controller,
            initialValue: widget.initialValue,
            obscureText: widget.obscure,
            obscuringCharacter: widget.obscuringCharacter,
            readOnly: widget.readOnly,
            keyboardType: widget.keyboardType,
            inputFormatters: widget.inputFormatters,
            validator: widget.validator,
            maxLines: widget.obscure ? 1 : widget.maxLines,
            minLines: widget.minLines,
            focusNode: _focusNode,
            maxLength: widget.maxLength,
            textCapitalization: widget.textCapitalization ?? TextCapitalization.none,
            onTap: widget.onTap,
            onFieldSubmitted: widget.onFieldSubmitted,
            decoration: InputDecoration(
              hintText: widget.hintText,
              hintStyle: w400_16a(),
              labelText:widget.labelText,
              labelStyle: w400_16a(color: AppColor.grey800),
              floatingLabelStyle: w400_12a(color: AppColor.blue600),
              prefixIcon: widget.prefixIcon,
              suffixIcon: widget.suffixIcon,
              filled: true,
              fillColor: widget.fillColor ?? Colors.white,
              contentPadding: widget.contentPadding ??
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4),
                borderSide: BorderSide(
                  color: AppColor.grey500,
                  width: 1,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4),
                borderSide:  BorderSide(
                  color: AppColor.blue600,
                  width: 2,
                ),
              ),
            ),
          ),
          if (widget.text != null) Padding(padding: const EdgeInsets.only(top: 4), child: widget.text!),
        ],
      ),
    );
  }
}

