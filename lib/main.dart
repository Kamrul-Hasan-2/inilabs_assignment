import 'package:flutter/material.dart';
import 'package:inilabs_assignment/app.dart';
import 'utils/pref_const.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Pref.init();
  runApp(const GithubRepo());
}

