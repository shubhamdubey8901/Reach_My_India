import 'package:flutter/material.dart';
import 'package:reachmyindia_repo/config/config.dart';
import 'package:reachmyindia_repo/main.dart';

import 'env/env.dart';

void main() async {
  await AppEnvironment.setupEnv(Environment.prod);
  await Config().initialize();
  runApp(MyApp());
}
