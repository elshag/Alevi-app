# AI Service Setup Guide

## Overview
The app uses OpenAI's ChatGPT API for various AI-powered features:
- **Chat**: AI coach conversations
- **Statistics**: AI-powered productivity insights
- **Task Creation**: AI-assisted task generation
- **Planning**: Intelligent task scheduling

## Firebase Remote Config Setup

### Step 1: Add API Key to Firebase Remote Config

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Select your project: `alevi-f7d60`
3. Navigate to **Remote Config** in the left sidebar
4. Click **Add parameter** or **Create configuration**
5. Add a new parameter with:
   - **Parameter key**: `api_gpt_key`
   - **Default value**: (leave empty or use placeholder for testing)
   - **Value type**: String
6. Click **Save**
7. Click **Publish changes** to activate

### Step 2: Set the Actual API Key

1. Get your OpenAI API key from [OpenAI Platform](https://platform.openai.com/api-keys)
2. In Firebase Remote Config, edit the `api_gpt_key` parameter
3. Set the **Value** to your actual OpenAI API key (starts with `sk-`)
4. Click **Save** and **Publish changes**

### Step 3: Verify Setup

The app will automatically:
- Fetch the key from Remote Config on first use
- Cache it for 1 hour to reduce API calls
- Log success/error messages in debug console

## Code Architecture

### Services Structure

```
lib/core/services/
├── ai_config_service.dart      # Fetches API key from Firebase Remote Config
├── ai_service.dart              # Core OpenAI API client
├── ai_chat_service.dart         # Chat functionality
├── ai_statistics_service.dart   # Statistics analysis
├── ai_task_creation_service.dart # Task creation
└── ai_planning_service.dart     # Task planning (updated to use AI)
```

### Dependency Injection

All services are registered as singletons using `@injectable`:
- `AiConfigService` - Manages API key fetching
- `AiService` - Core API client
- `AiChatService` - Chat service
- `AiStatisticsService` - Statistics service
- `AiTaskCreationService` - Task creation service
- `AiPlanningService` - Planning service (uses AI)

### Usage Examples

#### Chat Service
```dart
final aiChatService = getIt<AiChatService>();
final response = await aiChatService.sendMessage('Hello!');
```

#### Statistics Service
```dart
final aiStatsService = getIt<AiStatisticsService>();
final insights = await aiStatsService.analyzeStatistics(
  tasks: allTasks,
  startDate: weekStart,
  endDate: weekEnd,
);
```

#### Task Creation Service
```dart
final aiTaskService = getIt<AiTaskCreationService>();
final suggestion = await aiTaskService.createTaskFromDescription(
  'Prepare presentation for client meeting',
);
```

## Configuration Details

### Remote Config Settings
- **Fetch Timeout**: 10 seconds
- **Minimum Fetch Interval**: 1 hour
- **Cache Duration**: 1 hour (in app)

### API Settings
- **Model**: `gpt-4o-mini` (default, can be overridden)
- **Max Tokens**: 2000 (default)
- **Temperature**: 0.7 (default, varies by use case)

## Error Handling

The service handles errors gracefully:
1. **Missing Key**: Falls back to placeholder, logs warning
2. **Network Error**: Retries with cached value if available
3. **Invalid Key**: Validates key format (must start with `sk-`)
4. **API Error**: Returns user-friendly error messages

## Testing

### Test with Placeholder Key
1. Don't set the key in Remote Config
2. App will use placeholder and log warnings
3. AI features will show error messages

### Test with Real Key
1. Set your OpenAI API key in Remote Config
2. Restart the app or wait for cache to expire
3. Check debug logs for success message
4. Test AI features

## Troubleshooting

### Key Not Found
- Check Firebase Remote Config parameter name: `api_gpt_key`
- Verify the key is published (not just saved)
- Check debug logs for error messages

### Invalid Key Format
- OpenAI keys start with `sk-`
- Minimum length is typically 20+ characters
- Check for extra spaces or characters

### Network Issues
- Remote Config requires internet connection
- Check Firebase project configuration
- Verify app has proper Firebase setup

### Cache Issues
- Call `aiConfigService.clearCache()` to force refresh
- Or call `aiConfigService.refreshConfig()` to fetch fresh values

## Security Notes

⚠️ **Important**: 
- Never commit API keys to version control
- Always use Firebase Remote Config or secure storage
- Rotate keys regularly
- Monitor API usage in OpenAI dashboard
- Set up usage limits in OpenAI account

## Next Steps

1. Run `flutter pub get` to install dependencies
2. Run `flutter pub run build_runner build --delete-conflicting-outputs` to generate DI code
3. Set up the API key in Firebase Remote Config
4. Test the AI features in the app
