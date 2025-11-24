# Stripe Integration Setup Guide

This guide will help you set up and configure the Stripe payment integration in your Flutter app.

## Prerequisites

1. **Backend Server Running**: Make sure your Stripe backend server is running on port 3000 (or update the URL in `lib/config/app_config.dart`)

2. **Stripe Account**: You need a Stripe account with API keys

## Setup Steps

### 1. Install Dependencies

Run the following command in your Flutter project directory:

```bash
flutter pub get
```

### 2. Configure Backend URL

Edit `lib/config/app_config.dart` and update the `baseUrl` based on your testing environment:

- **iOS Simulator**: `http://localhost:3000`
- **Android Emulator**: `http://10.0.2.2:3000`
- **Physical Device**: `http://YOUR_COMPUTER_IP:3000` (e.g., `http://192.168.1.100:3000`)

### 3. Add Stripe Publishable Key

Edit `lib/config/app_config.dart` and replace `YOUR_STRIPE_PUBLISHABLE_KEY_HERE` with your actual Stripe publishable key:

```dart
static const String stripePublishableKey = 'pk_test_your_key_here';
```

You can find your publishable key in the [Stripe Dashboard](https://dashboard.stripe.com/apikeys).

### 4. iOS Configuration

For iOS, you need to add the Stripe URL scheme to your `Info.plist`:

1. Open `ios/Runner/Info.plist`
2. Add the following inside the `<dict>` tag:

```xml
<key>CFBundleURLTypes</key>
<array>
  <dict>
    <key>CFBundleURLSchemes</key>
    <array>
      <string>flutterstripe</string>
    </array>
  </dict>
</array>
```

### 5. Android Configuration

For Android, the configuration should work out of the box. However, if you encounter issues, make sure your `android/app/build.gradle` has:

```gradle
minSdkVersion 21
```

### 6. Start Backend Server

Make sure your backend server is running:

```bash
cd /Users/ravipoudel/backend-projects/stripe-backend
npm start
```

The server should be running on `http://localhost:3000`.

## Usage

1. **Launch the App**: Run `flutter run` to start the app

2. **Enter Payment Details**: 
   - Enter the amount you want to charge
   - Optionally add a description

3. **Proceed to Payment**: Click "Proceed to Payment"

4. **Complete Payment**: Use the Stripe Payment Sheet to enter card details and complete the payment

## Testing

Use Stripe test cards for testing:

- **Success**: `4242 4242 4242 4242`
- **Decline**: `4000 0000 0000 0002`
- **Requires Authentication**: `4000 0025 0000 3155`

Use any future expiry date, any 3-digit CVC, and any postal code.

## Troubleshooting

### Connection Issues

If you're getting connection errors:

1. **Check Backend URL**: Make sure the `baseUrl` in `app_config.dart` matches your environment
2. **Check Backend Server**: Verify the backend is running and accessible
3. **Check Network**: For physical devices, ensure your device and computer are on the same network

### Stripe Errors

1. **Invalid Publishable Key**: Make sure you've set the correct publishable key in `app_config.dart`
2. **Payment Sheet Not Showing**: Check that Stripe is properly initialized in `main.dart`

### Android Emulator

If testing on Android emulator, use `http://10.0.2.2:3000` instead of `localhost:3000`.

## API Endpoints Used

The app communicates with the following backend endpoints:

- `POST /api/stripe/create-payment-intent` - Creates a payment intent
- `GET /api/stripe/payment-intent/:id` - Retrieves payment intent status

## Next Steps

- Add customer creation flow
- Implement checkout session flow
- Add payment history
- Add error handling and retry logic

