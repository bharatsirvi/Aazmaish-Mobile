# ✨ Aazmaish - AI Fashion Studio

Transform your style with the power of AI! Aazmaish is a cutting-edge Flutter application that uses artificial intelligence to let you try on different outfits virtually.

## 🌟 Features

### 🎨 Modern Dark UI
- Beautiful gradient backgrounds
- Smooth animations and transitions
- Intuitive card-based interface
- Attractive color scheme with purple and pink accents

### 📸 Smart Image Selection
- Easy photo selection from gallery
- Optimized image quality for better processing
- Visual feedback for selected images
- Side-by-side image preview

### 🤖 AI-Powered Outfit Try-On
- Advanced AI processing for realistic outfit transformation
- Preserves facial features and body proportions
- Natural lighting and shadow integration
- High-quality output generation

### 💫 Enhanced User Experience
- Loading animations with rotation effects
- Real-time status updates
- Success and error notifications with styled snackbars
- Smooth result presentation with slide and fade animations

### 📥 Download & Share
- One-tap download functionality
- Images saved with unique timestamps
- Proper permissions handling
- Success confirmation messages

### 🔄 Quick Actions
- Reset functionality to try new combinations
- Change outfit option in result preview
- Start over with single tap
- Intuitive navigation

## 🛠️ Technical Features

### 🌐 Environment Configuration
- Environment variables support with `.env` file
- Flexible API endpoint configuration
- Easy deployment across different environments

### 📱 Cross-Platform Support
- Android and iOS compatibility
- Responsive design for different screen sizes
- Platform-specific optimizations

### 🔐 Secure API Integration
- Password-protected API access
- Proper error handling and timeout management
- Network connectivity checks

## 🚀 Getting Started

1. **Prerequisites**
   ```bash
   flutter --version  # Ensure Flutter is installed
   ```

2. **Installation**
   ```bash
   git clone <your-repo-url>
   cd aazmaish
   flutter pub get
   ```

3. **Configuration**
   - Update `.env` file with your API configuration
   - Set your server IP address in `API_BASE_URL`
   - Configure `API_PASSWORD` for your server

4. **Run the App**
   ```bash
   flutter run
   ```

## 🎯 How to Use

1. **Launch** the Aazmaish app
2. **Select** your photo using the "Your Photo" card
3. **Choose** an outfit image using the "Outfit" card
4. **Tap** "Transform Now!" to process the images
5. **Wait** for the AI magic to happen
6. **Download** or **share** your transformed image
7. **Reset** to try different combinations

## 🔧 Environment Variables

Create a `.env` file in the root directory:

```env
API_BASE_URL=http://YOUR_SERVER_IP:3000
API_PASSWORD=your_secure_password
ENVIRONMENT=development
```

## 📋 API Requirements

Your backend server should support:
- `POST /api/outfit-tryon` endpoint
- Multipart form data with `personImage` and `outfitImage`
- Header authentication with `x-api-password`
- JSON response with base64 encoded result image

## 🎨 UI Components

- **Gradient Backgrounds**: Multiple color gradients for visual appeal
- **Animated Cards**: Interactive image selection cards
- **Custom Buttons**: Styled buttons with gradients and shadows
- **Loading States**: Rotating icons and progress indicators
- **Result Display**: Animated result presentation with actions

## 📱 Supported Platforms

- ✅ Android 5.0+
- ✅ iOS 12.0+
- ✅ Web (Chrome, Safari, Firefox)

## 🤝 Contributing

Feel free to contribute to make Aazmaish even better!

## 📄 License

This project is licensed under the MIT License.

---

**Made with ❤️ and AI Magic**
