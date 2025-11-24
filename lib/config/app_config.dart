class AppConfig {
  // Update this to your backend URL
  // For local development, use: http://localhost:3000
  // For Android emulator, use: http://10.0.2.2:3000
  // For iOS simulator, use: http://localhost:3000
  // For physical device, use your computer's IP address: http://YOUR_IP:3000
  static const String baseUrl = 'http://10.0.2.2:4242';

  // Stripe publishable key - Get this from your Stripe Dashboard
  // For testing, use: pk_test_...
  // For production, use: pk_live_...
  static const String stripePublishableKey =
      'pk_test_51STLKFCRzRyUnFgFnS1NURHz653uo5dORdZBqmW3BZCpNXJhTHTg2fyxdDB2QaMI1PRCA7UQgEYnJ2cNiOEUCc2U00XoeTJXat';
}
