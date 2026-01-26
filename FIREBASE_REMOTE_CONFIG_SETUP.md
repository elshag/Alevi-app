# Firebase Remote Config Setup for OpenAI API Key

## Step-by-Step Instructions

### Step 1: Access Firebase Console

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Sign in with your Google account
3. Select your project: **alevi-f7d60**

### Step 2: Navigate to Remote Config

1. In the left sidebar, click on **Remote Config**
   - If you don't see it, click the **Build** section to expand it
   - Then click **Remote Config**

### Step 3: Create/Add Parameter

1. If this is your first time:
   - Click **Create configuration** button
   - Or click **Add parameter** if you already have parameters

2. Fill in the parameter details:
   - **Parameter key**: `api_gpt_key`
     - ⚠️ Must be exactly: `api_gpt_key` (case-sensitive)
   - **Default value**: (leave empty or use placeholder like `sk-placeholder`)
   - **Description** (optional): "OpenAI API key for AI features"

3. Click **Save**

### Step 4: Set the Actual API Key Value

1. Find the `api_gpt_key` parameter in the list
2. Click on the parameter (or click the **Edit** icon/pencil)
3. In the **Value** field, paste your OpenAI API key:
   ```
   sk-proj-REDACTED
   ```
4. Click **Save**

### Step 5: Publish Changes

⚠️ **IMPORTANT**: You must publish changes for them to take effect!

1. After saving, you'll see a banner at the top saying "You have unpublished changes"
2. Click **Publish changes** button
3. Confirm the publish action
4. Wait for the confirmation message

### Step 6: Verify Setup

1. In Remote Config, verify:
   - Parameter `api_gpt_key` exists
   - Value is set (you'll see dots/asterisks for security)
   - Status shows as "Published"

2. Restart your Flutter app

3. Check the debug console for:
   ```
   ✅ Firebase Remote Config initialized successfully
   ✅ API key fetched from Remote Config (length: XX)
   ```

## Troubleshooting

### Key Not Found Error

**Problem**: App shows "API key not configured"

**Solutions**:
- ✅ Verify parameter name is exactly: `api_gpt_key` (case-sensitive, no spaces)
- ✅ Make sure you clicked **Publish changes** (not just Save)
- ✅ Wait 10-30 seconds after publishing, then restart app
- ✅ Check Firebase project is correct (`alevi-f7d60`)

### Invalid Key Format

**Problem**: "API key from Remote Config is invalid or empty"

**Solutions**:
- ✅ Verify key starts with `sk-` or `sk-proj-`
- ✅ Check for extra spaces (trim whitespace)
- ✅ Ensure full key is copied (very long string)
- ✅ Verify key hasn't expired or been revoked

### Remote Config Not Initializing

**Problem**: "Error initializing Firebase Remote Config"

**Solutions**:
- ✅ Check internet connection
- ✅ Verify Firebase is properly initialized in app
- ✅ Check Firebase project configuration
- ✅ Verify `firebase_remote_config` package is in `pubspec.yaml`
- ✅ Try clearing app data and reinstalling

### Still Using Placeholder

**Problem**: App uses placeholder key even after setup

**Solutions**:
- ✅ Force refresh: Call `aiConfigService.refreshConfig()` in code
- ✅ Clear app cache: Uninstall and reinstall app
- ✅ Check Remote Config fetch interval (minimum 1 hour by default)
- ✅ Verify parameter is published (not just saved as draft)

## Testing the Setup

1. **Check Debug Logs**:
   ```
   ✅ Firebase Remote Config initialized successfully
   ✅ API key fetched from Remote Config (length: 200+)
   ```

2. **Test AI Features**:
   - Open Coach screen
   - Send a message
   - Should get AI response (not error)

3. **Verify Key Format**:
   - Key should start with `sk-` or `sk-proj-`
   - Length should be 50+ characters
   - No spaces or line breaks

## Security Best Practices

1. ✅ **Never commit API keys to git**
2. ✅ **Use Firebase Remote Config for production**
3. ✅ **Set up usage limits in OpenAI dashboard**
4. ✅ **Monitor API usage regularly**
5. ✅ **Rotate keys periodically**
6. ✅ **Use different keys for dev/staging/prod**

## Quick Reference

- **Parameter Key**: `api_gpt_key`
- **Firebase Project**: `alevi-f7d60`
- **Location**: Firebase Console → Remote Config
- **Your API Key**: `sk-proj-REDACTED`

## Next Steps After Setup

1. ✅ Publish the parameter in Firebase
2. ✅ Restart the Flutter app
3. ✅ Test AI chat feature
4. ✅ Verify no errors in console
5. ✅ Remove hardcoded key from code (already done)
