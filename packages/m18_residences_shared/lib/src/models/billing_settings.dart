/// Billing defaults the admin sets (`GET`/`PUT /api/billing-settings`).
class BillingSettings {
  /// The highest electricity rate (whole pesos per kWh) the server accepts, for a bill or as the default.
  static const maxElectricityRate = 1000;

  /// The rate (whole pesos per kWh) a new bill starts from.
  final int electricityRate;

  const BillingSettings({required this.electricityRate});

  factory BillingSettings.fromJson(Map<String, dynamic> json) => BillingSettings(electricityRate: json['electricity_rate'] as int);

  Map<String, dynamic> toJson() => {'electricity_rate': electricityRate};
}
