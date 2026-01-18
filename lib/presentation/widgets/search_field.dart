import 'package:flutter/material.dart';
import 'package:gyawun_video/l10n/app_localizations.dart';
import 'package:yaru/yaru.dart';

class TitleBarSearchField extends StatefulWidget {
  final ValueChanged<String>? onChanged;
  final VoidCallback? onSubmitted;

  const TitleBarSearchField({super.key, this.onChanged, this.onSubmitted});

  @override
  State<TitleBarSearchField> createState() => _TitleBarSearchFieldState();
}

class _TitleBarSearchFieldState extends State<TitleBarSearchField> {
  late TextEditingController controller;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController();
  }

  @override
  void dispose() {
    super.dispose();
    controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 260,
      child: YaruSearchField(
        controller: controller,
        hintText: AppLocalizations.of(context)!.searchHint,
        autofocus: false,
        onChanged: widget.onChanged,
        onSubmitted: (_) => widget.onSubmitted?.call(),
        radius: Radius.circular(kYaruButtonRadius),
        height: kYaruAppBarHeight - 10,
        clearIcon: Icon(YaruIcons.edit_clear),
        onClear: () => controller.clear(),
      ),
    );
  }
}
