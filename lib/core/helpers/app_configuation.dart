import 'package:flutter/material.dart';
import 'package:wastemonie_mobile_app_v2/core/enums/app_flavor_enum.dart';

final appConfiguration = ValueNotifier<AppConfiguation>(AppConfiguation());

class AppConfiguation extends ChangeNotifier {
  static final AppConfiguation _instance = AppConfiguation._internal();

  factory AppConfiguation() => _instance;

  AppConfiguation._internal();

  String _baseUrl = "http://localhost:3000";
  AppFlavors _flavor = AppFlavors.dev;
  String _googleMapsApiKey = "";

  get baseUrl => _baseUrl;
  get flavor => _flavor;
  get googleMapsApiKey => _googleMapsApiKey;

  void setup() {
    final flavor = const String.fromEnvironment('flavor');
    _flavor = AppFlavors.values.firstWhere((e) => e.name == flavor);
    _baseUrl = const String.fromEnvironment('baseUrl');
    _googleMapsApiKey = const String.fromEnvironment('googleMapsApiKey');

    notifyListeners();
  }
}
