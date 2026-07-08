import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class FBDatePickerField extends StatefulWidget {
  final TextEditingController controller;

  /// Initial date to show/seed the picker & field (optional).
  final DateTime? initialDate;

  /// First & last selectable dates.
  final DateTime firstDate;
  final DateTime lastDate;

  /// Pattern used to format the text in the field. Default: 'yyyy-MM-dd'.
  final String format;

  /// Locale string for formatting & picker (e.g. 'ar_AE', 'en_AE').
  final String? locale;

  /// If true, validates on every change (maps to AutovalidateMode.always).
  final bool autovalidate;

  /// Shorthand label; applied to decoration.labelText if decoration is null
  /// or its labelText is not set.
  final String? dateLabelText;

  /// Usual TextFormField params.
  final InputDecoration? decoration;
  final TextStyle? style;
  final FormFieldValidator<String>? validator;
  final FormFieldSetter<String>? onSaved;
  final ValueChanged<String>? onChanged;

  /// Keep it readOnly so tap opens the date picker.
  final bool readOnly;

  const FBDatePickerField({
    super.key,
    required this.controller,
    required this.firstDate,
    required this.lastDate,
    this.initialDate,
    this.format = 'yyyy-MM-dd',
    this.locale,
    this.autovalidate = false,
    this.dateLabelText,
    this.decoration,
    this.style,
    this.validator,
    this.onSaved,
    this.onChanged,
    this.readOnly = true,
  });

  @override
  State<FBDatePickerField> createState() => _FBDatePickerFieldState();
}

class _FBDatePickerFieldState extends State<FBDatePickerField> {
  DateTime? _current;

  @override
  void initState() {
    super.initState();

    // Seed from controller text OR from initialDate.
    if ((widget.controller.text).trim().isNotEmpty) {
      _parseFromController();
    } else if (widget.initialDate != null) {
      _current = _bounded(widget.initialDate!);
      widget.controller.text =
          DateFormat(widget.format, widget.locale).format(_current!);
    }
  }

  @override
  void didUpdateWidget(covariant FBDatePickerField oldWidget) {
    super.didUpdateWidget(oldWidget);

    // If initialDate changed and controller is empty, re-seed.
    final textEmpty = widget.controller.text.trim().isEmpty;
    if (oldWidget.initialDate != widget.initialDate && textEmpty) {
      if (widget.initialDate != null) {
        _current = _bounded(widget.initialDate!);
        widget.controller.text =
            DateFormat(widget.format, widget.locale).format(_current!);
      } else {
        _current = null;
      }
    }

    // If text/format/locale changed, try to parse again.
    if (oldWidget.controller.text != widget.controller.text ||
        oldWidget.format != widget.format ||
        oldWidget.locale != widget.locale) {
      _parseFromController();
    }
  }

  DateTime _bounded(DateTime d) {
    if (d.isBefore(widget.firstDate)) return widget.firstDate;
    if (d.isAfter(widget.lastDate)) return widget.lastDate;
    return DateTime(d.year, d.month, d.day);
  }

  void _parseFromController() {
    final text = widget.controller.text.trim();
    if (text.isEmpty) {
      _current = null;
      return;
    }
    try {
      final fmt = DateFormat(widget.format, widget.locale);
      _current = _bounded(fmt.parseStrict(text));
    } catch (_) {
      _current = null; // ignore parse errors; picker will use a sane default
    }
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    DateTime candidate = _current ?? now;
    candidate = _bounded(candidate);

    final picked = await showDatePicker(
      context: context,
      initialDate: candidate,
      firstDate: widget.firstDate,
      lastDate: widget.lastDate,
      locale: widget.locale != null ? Locale(widget.locale!) : null,
    );

    if (picked != null) {
      _current = DateTime(picked.year, picked.month, picked.day);
      final formatted =
          DateFormat(widget.format, widget.locale).format(_current!);
      widget.controller.text = formatted;
      widget.onChanged?.call(formatted);
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    // If caller didn’t pass a full decoration, compose one with dateLabelText.
    final baseDecoration = widget.decoration ?? const InputDecoration();
    final effectiveDecoration = baseDecoration.copyWith(
      labelText: baseDecoration.labelText ?? widget.dateLabelText,
    );

    return TextFormField(
      controller: widget.controller,
      readOnly: widget.readOnly,
      style: widget.style,
      decoration: effectiveDecoration,
      validator: widget.validator,
      onSaved: widget.onSaved,
      autovalidateMode:
          widget.autovalidate ? AutovalidateMode.always : AutovalidateMode.disabled,
      onTap: widget.readOnly ? _pickDate : null,
      onChanged: widget.readOnly ? null : widget.onChanged,
    );
  }
}
