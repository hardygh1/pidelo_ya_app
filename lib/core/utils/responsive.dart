import 'package:flutter/widgets.dart';
import 'package:responsive_framework/responsive_framework.dart';

/// Grid-column counts tuned per breakpoint so category/product grids scale
/// from a portrait phone up to a wide kiosk landscape screen.
int gridColumns(BuildContext context, {int mobile = 2, int tablet = 3, int desktop = 4}) {
  final breakpoints = ResponsiveBreakpoints.of(context);
  if (breakpoints.largerThan(DESKTOP)) return desktop + 1;
  if (breakpoints.largerThan(TABLET)) return desktop;
  if (breakpoints.largerThan(MOBILE)) return tablet;
  return mobile;
}
