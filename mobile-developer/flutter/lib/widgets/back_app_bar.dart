import 'package:material_ui/material_ui.dart';

AppBar backAppBar(BuildContext context, String title) => AppBar(
  leadingWidth: 64,
  leading: IconButton(
    tooltip: 'Back',
    onPressed: () => Navigator.maybePop(context),
    icon: Image.asset('assets/images/ic_back.png', width: 24, height: 24),
  ),
  title: Text(title),
);
