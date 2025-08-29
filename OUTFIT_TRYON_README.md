# Outfit Try-On App

A Flutter mobile application that allows users to try on outfits using AI-powered image processing.

## Features

- **Image Selection**: Select person and outfit images from gallery
- **AI Processing**: Uses AI API to generate outfit try-on results
- **Image Display**: Shows the processed result with the outfit applied to the person
- **Download**: Save the result image to device storage

## Setup Instructions

### 1. API Configuration
Before using the app, you need to configure the API password:

1. Open `lib/main.dart`
2. Find the line: `static const String apiPassword = 'your_password';`
3. Replace `'your_password'` with your actual API password

### 2. Install Dependencies
Run the following command in the project root:
```bash
flutter pub get
```

### 3. Platform-Specific Setup

#### Android
The app already includes necessary permissions in `android/app/src/main/AndroidManifest.xml`:
- Internet access
- Read/Write external storage
- Camera access

#### iOS
The app includes usage descriptions in `ios/Runner/Info.plist`:
- Camera usage
- Photo library access

### 4. Run the App
```bash
flutter run
```

## How to Use

1. **Select Person Image**: Tap "Select Person Image" to choose a photo of the person
2. **Select Outfit Image**: Tap "Select Outfit Image" to choose the outfit to try on
3. **Process**: Tap "Try On Outfit" to send the images to the AI API
4. **View Result**: The processed image will appear in the Result section
5. **Download**: Tap "Download Image" to save the result to your device

## API Details

- **Base URL**: https://gemini-api-server-6zco.onrender.com
- **Endpoint**: POST /api/outfit-tryon
- **Headers**: x-api-password: your_password
- **Form Data**: 
  - personImage: (image file)
  - outfitImage: (image file)

## Dependencies

- `image_picker`: For selecting images from gallery
- `dio`: For HTTP requests to the API
- `path_provider`: For accessing device storage
- `permission_handler`: For managing app permissions

## Troubleshooting

### Common Issues

1. **Permission Denied**: Make sure the app has camera and storage permissions
2. **API Error**: Check your API password and internet connection
3. **Download Failed**: Ensure the app has write permissions to external storage

### Error Messages

The app provides clear error messages for:
- Missing images
- API failures
- Permission issues
- Download problems

## Platform Support

- ✅ Android
- ✅ iOS
- ❌ Web (file operations not supported)
- ❌ Desktop platforms

## Notes

- Supported image formats: JPG, PNG
- The app requires internet connection for API calls
- Large images may take longer to process
- Downloaded images are saved with timestamp in filename
