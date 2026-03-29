import 'package:flutter/material.dart';

import '../injection/injection.dart';
import '../services/analytics_events.dart';
import '../services/analytics_service.dart';

Future<T?> showTrackedModalBottomSheet<T>({
  required BuildContext context,
  required String modalName,
  required WidgetBuilder builder,
  bool isScrollControlled = false,
  Color? backgroundColor,
}) {
  getIt<AnalyticsService>().logEvent(
    name: AnalyticsEvents.modalOpened,
    parameters: {AnalyticsParams.modalName: modalName},
  );

  return showModalBottomSheet<T>(
    context: context,
    barrierColor: Colors.transparent,
    isScrollControlled: isScrollControlled,
    backgroundColor: backgroundColor,
    routeSettings: RouteSettings(name: modalName),
    builder: builder,
  );
}
