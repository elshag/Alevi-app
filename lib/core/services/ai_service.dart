import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter/foundation.dart';
import 'ai_config_service.dart';
import '../../domain/entities/ai_chat_message.dart';

@singleton
class AiService {
  final AiConfigService _configService;
  final Dio _dio;

  static const String _baseUrl = 'https://api.openai.com/v1';
  static const String _defaultModel = 'gpt-4o-mini';
  static const int _defaultMaxTokens = 2000;
  static const double _defaultTemperature = 0.7;

  AiService(this._configService, this._dio);

  Future<String> chatCompletion({
    required List<AiChatMessage> messages,
    String? model,
    double? temperature,
    int? maxTokens,
    String? systemPrompt,
  }) async {
    try {
      final apiKey = await _configService.getApiKey();

      if (apiKey.contains('placeholder')) {
        throw Exception(
          'OpenAI API key not configured. Please set it in Firebase Remote Config with key: api_gpt_key',
        );
      }

      final requestMessages = <Map<String, dynamic>>[];

      // Add system prompt if provided
      if (systemPrompt != null && systemPrompt.isNotEmpty) {
        requestMessages.add(AiChatMessage.system(systemPrompt).toJson());
      }

      // Add user / assistant messages
      requestMessages.addAll(messages.map((m) => m.toJson()));

      final response = await _dio.post(
        '$_baseUrl/chat/completions',
        options: Options(
          headers: {
            'Authorization': 'Bearer $apiKey',
            'Content-Type': 'application/json',
          },
        ),
        data: {
          'model': model ?? _defaultModel,
          'messages': requestMessages,
          'temperature': temperature ?? _defaultTemperature,
          'max_tokens': maxTokens ?? _defaultMaxTokens,
        },
      );

      if (response.statusCode == 200 && response.data != null) {
        final content =
            response.data['choices']?[0]?['message']?['content'] as String?;
        if (content != null) {
          return content.trim();
        }
        throw Exception('Invalid response format from OpenAI');
      } else {
        throw Exception('OpenAI API error: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        final errorData = e.response?.data;
        final errorMessage = errorData?['error']?['message'] ?? 'Unknown error';
        throw Exception('OpenAI API error: $errorMessage');
      }
      throw Exception('Network error: ${e.message}');
    } catch (e) {
      debugPrint('Error in AI chat completion: $e');
      rethrow;
    }
  }

  /// Generates a simple text completion (legacy endpoint,   prefer chatCompletion)
  Future<String> textCompletion({
    required String prompt,
    String? model,
    double? temperature,
    int? maxTokens,
  }) async {
    final messages = [AiChatMessage.user(prompt)];
    return chatCompletion(
      messages: messages,
      model: model,
      temperature: temperature,
      maxTokens: maxTokens,
    );
  }

  Future<bool> isConfigured() async {
    return await _configService.isApiKeyConfigured();
  }
}
