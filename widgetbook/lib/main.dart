import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'widgetbook_app.dart';

void main() {
  LicenseRegistry.addLicense(() async* {
    final text = await rootBundle.loadString(
      'packages/pigui_apps_widgetbook/assets/fonts/Poppins-OFL.txt',
    );
    yield LicenseEntryWithLineBreaks(const ['Poppins'], text);
  });
  runApp(const PiguiWidgetbookApp());
}
