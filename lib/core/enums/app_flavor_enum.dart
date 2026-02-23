enum AppFlavors {
  production,
  staging,
  dev,
  mock;

  String get name {
    switch (this) {
      case AppFlavors.production:
        return 'production';
      case AppFlavors.staging:
        return 'staging';
      case AppFlavors.dev:
        return 'dev';
      case AppFlavors.mock:
        return 'mock';
    }
  }

  bool get isProduction => this == AppFlavors.production;
  bool get isStaging => this == AppFlavors.staging;
  bool get isDev => this == AppFlavors.dev;
  bool get isNotProduction => this != AppFlavors.production;
  bool get isMock => this == AppFlavors.mock;
}
