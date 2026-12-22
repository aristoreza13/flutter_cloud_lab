import 'package:material_ui/material_ui.dart';
import 'package:flutter_cloud_lab/core/layout/breakpoints.dart';

class ResponsivePage extends StatelessWidget {
  const ResponsivePage({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.fromLTRB(20, 12, 20, 24),
  });

  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth > Breakpoints.contentMaxWidth
            ? Breakpoints.contentMaxWidth
            : constraints.maxWidth;

        return Align(
          alignment: Alignment.topCenter,
          child: SizedBox(
            width: width,
            height: constraints.maxHeight,
            child: Padding(padding: padding, child: child),
          ),
        );
      },
    );
  }
}
