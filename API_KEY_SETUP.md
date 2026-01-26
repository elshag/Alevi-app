# OpenAI API Key Setup Guide

## Quick Testing (Temporary)

For quick testing without Firebase Remote Config:

1. Open `lib/core/services/ai_config_service.dart`
2. Find line 8: `const bool _useHardcodedKey = false;`
3. Change to: `const bool _useHardcodedKey = true;`
4. Find line 12: `const String _hardcodedApiKey = 'sk-your-actual-openai-api-key-here';`
5. Replace with your actual OpenAI API key: `const String _hardcodedApiKey = 'sk-...';`
6. Restart the app

⚠️ **IMPORTANT**: 
- Never commit real API keys to git
- This is only for testing
- Use Firebase Remote Config for production

## Production Setup (Firebase Remote Config)

### Step 1: Get Your OpenAI API Key

1. Go to [OpenAI Platform](https://platform.openai.com/api-keys)
2. Sign in or create an account
3. Click "Create new secret key"
4. Copy the key (starts with `sk-`)
5. Save it securely - you won't be able to see it again

### Step 2: Add to Firebase Remote Config

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Select your project: `alevi-f7d60`
3. Navigate to **Remote Config** in the left sidebar
4. Click **Add parameter** (or **Create configuration** if first time)
5. Fill in:
   - **Parameter key**: `api_gpt_key`
   - **Default value**: (leave empty or use placeholder)
   - **Value type**: String
6. Click **Save**
7. Click **Publish changes** to activate

### Step 3: Set the Actual Key

1. In Firebase Remote Config, find the `api_gpt_key` parameter
2. Click **Edit** (pencil icon)
3. In the **Value** field, paste your OpenAI API key
4. Click **Save**
5. Click **Publish changes** again

### Step 4: Verify Setup

1. Restart your app
2. Check the debug console for:
   - `✅ Firebase Remote Config initialized successfully`
   - `✅ API key fetched from Remote Config (length: XX)`

If you see warnings, the key might not be set correctly.

## Troubleshooting

### Key Not Found
- Verify parameter name is exactly: `api_gpt_key`
- Make sure you clicked **Publish changes** (not just Save)
- Wait a few seconds and restart the app

### Invalid Key Format
- OpenAI keys start with `sk-`
- Minimum length is typically 20+ characters
- Check for extra spaces or characters

### Network Issues
- Ensure device has internet connection
- Check Firebase project configuration
- Verify Remote Config is enabled in Firebase Console

## Security Best Practices

1. ✅ Use Firebase Remote Config for production
2. ✅ Never commit API keys to version control
3. ✅ Rotate keys regularly
4. ✅ Set usage limits in OpenAI dashboard
5. ✅ Monitor API usage
6. ❌ Don't hardcode keys in production code
7. ❌ Don't share keys publicly

## Testing Mode

The app has a testing mode flag in `subscription_store.dart`:
- Set `_testingMode = true` to enable all pro features
- This allows testing AI features without subscription checks
