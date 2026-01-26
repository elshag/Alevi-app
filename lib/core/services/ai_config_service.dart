import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter/foundation.dart';

@singleton
class AiConfigService {
  FirebaseRemoteConfig? _remoteConfig;
  bool _isInitialized = false;
  
  String? _cachedApiKey;
  DateTime? _cacheTimestamp;
  static const Duration _cacheDuration = Duration(hours: 1);
  static const String _configKey = 'api_gpt_key';

  Future<void> _initializeRemoteConfig() async {
    if (_isInitialized && _remoteConfig != null) return;

    try {
      _remoteConfig = FirebaseRemoteConfig.instance;
      
      // Set default values (optional, helps with first load)
      await _remoteConfig!.setDefaults({
        _configKey: '',
      });
      
      // Use shorter fetch interval for development/testing
      // In production, you might want to use Duration(hours: 1)
      await _remoteConfig!.setConfigSettings(
        RemoteConfigSettings(
          fetchTimeout: const Duration(seconds: 10),
          minimumFetchInterval: Duration.zero, // Allow immediate fetches for testing
        ),
      );

      // Force fetch and activate
      final activated = await _remoteConfig!.fetchAndActivate();
      _isInitialized = true;
      debugPrint('✅ Firebase Remote Config initialized successfully');
      debugPrint('📊 Remote Config activated: $activated');
    } catch (e) {
      debugPrint('❌ Error initializing Firebase Remote Config: $e');
      _isInitialized = false;
    }
  }

  Future<String> getApiKey() async {
    // Return cached key if still valid
    if (_cachedApiKey != null && 
        _cacheTimestamp != null && 
        DateTime.now().difference(_cacheTimestamp!) < _cacheDuration) {
      debugPrint('📦 Using cached API key');
      return _cachedApiKey!;
    }

    // Try to fetch from Firebase Remote Config
    try {
      await _initializeRemoteConfig();

      if (_remoteConfig != null) {
        // Force a fresh fetch and wait for it to complete
        debugPrint('🔄 Fetching fresh Remote Config values...');
        try {
          await _remoteConfig!.fetch();
          debugPrint('📥 Remote Config fetch completed');
          
          // Activate the fetched values
          final activated = await _remoteConfig!.activate();
          debugPrint('✅ Remote Config activated: $activated');
        } catch (fetchError) {
          debugPrint('⚠️ Error during fetch (using cached values): $fetchError');
        }

        // Get the key value
        final apiKey = _remoteConfig!.getString(_configKey).trim();
        final preview = apiKey.length > 10 ? '${apiKey.substring(0, 10)}...' : apiKey;
        debugPrint('🔑 Retrieved key from Remote Config: length=${apiKey.length}, preview=$preview');
        
        // Accept keys starting with 'sk-' (includes 'sk-proj-' for project keys)
        if (apiKey.isNotEmpty && 
            apiKey.length > 10 && 
            !apiKey.contains('placeholder') &&
            apiKey.startsWith('sk-')) {
          _cachedApiKey = apiKey;
          _cacheTimestamp = DateTime.now();
          debugPrint('✅ API key fetched from Remote Config successfully (length: ${apiKey.length})');
          return apiKey;
        } else {
          debugPrint('⚠️ API key from Remote Config is invalid or empty');
          debugPrint('   - Empty: ${apiKey.isEmpty}');
          debugPrint('   - Length: ${apiKey.length}');
          debugPrint('   - Contains placeholder: ${apiKey.contains('placeholder')}');
          debugPrint('   - Starts with sk-: ${apiKey.startsWith('sk-')}');
        }
      } else {
        debugPrint('❌ Remote Config is null after initialization');
      }
    } catch (e) {
      debugPrint('❌ Error fetching API key from Remote Config: $e');
      debugPrint('   Stack trace: ${StackTrace.current}');
    }

    // Fallback to placeholder
    const placeholderKey = 'sk-placeholder-replace-with-real-key-from-firebase';
    debugPrint('⚠️ Using placeholder API key. Please configure the key in Firebase Remote Config');
    debugPrint('   Parameter key: $_configKey');
    debugPrint('   Make sure you:');
    debugPrint('   1. Created parameter "api_gpt_key" in Firebase Remote Config');
    debugPrint('   2. Set the value to your OpenAI API key');
    debugPrint('   3. Clicked "Publish changes" (not just Save)');
    return placeholderKey;
  }

  void clearCache() {
    _cachedApiKey = null;
    _cacheTimestamp = null;
  }

  Future<void> refreshConfig() async {
    try {
      await _initializeRemoteConfig();
      if (_remoteConfig != null) {
        await _remoteConfig!.fetchAndActivate();
        clearCache();
        debugPrint('✅ Remote Config refreshed');
      }
    } catch (e) {
      debugPrint('Error refreshing Remote Config: $e');
    }
  }

  /// Checks if API key is configured in Firebase Remote Config
  Future<bool> isApiKeyConfigured() async {
    final key = await getApiKey();
    return key != 'sk-placeholder-replace-with-real-key-from-firebase' &&
           !key.contains('placeholder');
  }
}
