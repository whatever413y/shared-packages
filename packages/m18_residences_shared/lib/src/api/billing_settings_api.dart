import '../models/billing_settings.dart';
import 'api_client.dart';

/// Billing defaults (admin only): the electricity rate new bills start from.
class BillingSettingsApi {
  final ApiClient _client;

  BillingSettingsApi(this._client);

  Future<BillingSettings> get() async => BillingSettings.fromJson(await _client.get('/billing-settings') as Map<String, dynamic>);

  Future<BillingSettings> update(BillingSettings settings) async =>
      BillingSettings.fromJson(await _client.put('/billing-settings', body: settings.toJson()) as Map<String, dynamic>);
}
