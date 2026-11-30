import 'package:material_ui/material_ui.dart';

extension OverlayExtension on Widget {
  Widget overlap({
    bool showWhen = false,
    bool ignorePointer = true,
  }) {
    if (!showWhen) return this;
    return IgnorePointer(
      ignoring: ignorePointer,
      child: ColorFiltered(
        colorFilter: ColorFilter.mode(
          Colors.white.withValues(alpha: 0.40),
          BlendMode.dstIn,
        ),
        child: this,
      ),
    );
  }
}

extension ExpansibleControllerExt on ExpansibleController {
  void toggle() => isExpanded ? collapse() : expand();
}
