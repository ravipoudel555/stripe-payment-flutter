import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import '../config/app_config.dart';

class StripeApiService {
  static final StripeApiService _instance = StripeApiService._internal();
  factory StripeApiService() => _instance;
  StripeApiService._internal();

  final String baseUrl = AppConfig.baseUrl;

  late final Dio _dio =
      Dio(
          BaseOptions(
            baseUrl: baseUrl,
            headers: {'Content-Type': 'application/json'},
            connectTimeout: const Duration(seconds: 30),
            receiveTimeout: const Duration(seconds: 30),
          ),
        )
        ..interceptors.add(
          PrettyDioLogger(
            requestHeader: true,
            requestBody: true,
            responseBody: true,
            responseHeader: false,
            error: true,
            compact: true,
            maxWidth: 90,
          ),
        );

  /// Create a payment intent
  Future<PaymentIntentResponse> createPaymentIntent({
    required double amount,
    String currency = 'usd',
    Map<String, dynamic>? metadata,
  }) async {
    try {
      final response = await _dio.post(
        '/api/stripe/create-payment-intent',
        data: {
          'amount': amount,
          'currency': currency,
          'metadata': metadata ?? {},
        },
      );

      if (response.statusCode == 200) {
        final data = response.data;
        return PaymentIntentResponse(
          clientSecret: data['clientSecret'],
          paymentIntentId: data['paymentIntentId'],
        );
      } else {
        throw Exception(
          response.data['error'] ?? 'Failed to create payment intent',
        );
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(
          e.response?.data['error'] ?? 'Failed to create payment intent',
        );
      }
      throw Exception('Error creating payment intent: ${e.message}');
    } catch (e) {
      throw Exception('Error creating payment intent: $e');
    }
  }

  /// Retrieve a payment intent
  Future<Map<String, dynamic>> getPaymentIntent(String paymentIntentId) async {
    try {
      final response = await _dio.get(
        '/api/stripe/payment-intent/$paymentIntentId',
      );

      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw Exception(
          response.data['error'] ?? 'Failed to retrieve payment intent',
        );
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(
          e.response?.data['error'] ?? 'Failed to retrieve payment intent',
        );
      }
      throw Exception('Error retrieving payment intent: ${e.message}');
    } catch (e) {
      throw Exception('Error retrieving payment intent: $e');
    }
  }

  /// Create a checkout session
  Future<CheckoutSessionResponse> createCheckoutSession({
    required List<LineItem> lineItems,
    required String successUrl,
    required String cancelUrl,
    String mode = 'payment',
    String? customerEmail,
    Map<String, dynamic>? metadata,
  }) async {
    try {
      final response = await _dio.post(
        '/api/stripe/create-checkout-session',
        data: {
          'line_items': lineItems.map((item) => item.toJson()).toList(),
          'mode': mode,
          'success_url': successUrl,
          'cancel_url': cancelUrl,
          if (customerEmail != null) 'customer_email': customerEmail,
          'metadata': metadata ?? {},
        },
      );

      if (response.statusCode == 200) {
        final data = response.data;
        return CheckoutSessionResponse(
          sessionId: data['sessionId'],
          url: data['url'],
        );
      } else {
        throw Exception(
          response.data['error'] ?? 'Failed to create checkout session',
        );
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(
          e.response?.data['error'] ?? 'Failed to create checkout session',
        );
      }
      throw Exception('Error creating checkout session: ${e.message}');
    } catch (e) {
      throw Exception('Error creating checkout session: $e');
    }
  }

  /// Create a customer
  Future<CustomerResponse> createCustomer({
    required String email,
    String? name,
    String? phone,
    Map<String, dynamic>? metadata,
  }) async {
    try {
      final response = await _dio.post(
        '/api/stripe/create-customer',
        data: {
          'email': email,
          if (name != null) 'name': name,
          if (phone != null) 'phone': phone,
          'metadata': metadata ?? {},
        },
      );

      if (response.statusCode == 200) {
        final data = response.data;
        return CustomerResponse(
          customerId: data['customerId'],
          email: data['email'],
          name: data['name'],
        );
      } else {
        throw Exception(response.data['error'] ?? 'Failed to create customer');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(
          e.response?.data['error'] ?? 'Failed to create customer',
        );
      }
      throw Exception('Error creating customer: ${e.message}');
    } catch (e) {
      throw Exception('Error creating customer: $e');
    }
  }
}

class PaymentIntentResponse {
  final String clientSecret;
  final String paymentIntentId;

  PaymentIntentResponse({
    required this.clientSecret,
    required this.paymentIntentId,
  });
}

class CheckoutSessionResponse {
  final String sessionId;
  final String url;

  CheckoutSessionResponse({required this.sessionId, required this.url});
}

class CustomerResponse {
  final String customerId;
  final String? email;
  final String? name;

  CustomerResponse({required this.customerId, this.email, this.name});
}

class LineItem {
  final String name;
  final String? description;
  final double price;
  final String currency;
  final int quantity;
  final List<String>? images;

  LineItem({
    required this.name,
    this.description,
    required this.price,
    this.currency = 'usd',
    this.quantity = 1,
    this.images,
  });

  Map<String, dynamic> toJson() => {
    'name': name,
    if (description != null) 'description': description,
    'price': price,
    'currency': currency,
    'quantity': quantity,
    if (images != null) 'images': images,
  };
}
