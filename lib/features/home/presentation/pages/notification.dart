import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../widgets/notification_widgets.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NotificationWidgets(),
    );
  }
}
