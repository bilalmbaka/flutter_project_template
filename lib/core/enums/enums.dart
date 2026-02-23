enum Status {
  success,
  initial,
  loading,
  failed,
  noNetwork,
  notVerified,
  booked,
  error,
}

enum ScreenSize {
  small,
  mediumSmall,
  medium,
  large;

  bool isSmall() => this == ScreenSize.small;
  bool isMediumSmall() => this == ScreenSize.mediumSmall;
  bool isMedium() => this == ScreenSize.medium;
  bool isLarge() => this == ScreenSize.large;
}

enum WalletType {
  primary,
  commission;

  bool isPrimary() => this == WalletType.primary;
  bool isCommission() => this == WalletType.commission;
}
