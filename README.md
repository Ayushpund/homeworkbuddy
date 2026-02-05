# 🎓 HomeworkBuddy - AI Math Problem Solver

## 🚀 Quick Start Guide

### Step 1: Get Your Gemini API Key

1. Visit [Google AI Studio](https://makersuite.google.com/app/apikey)
2. Sign in with your Google account
3. Click "Create API Key"
4. Copy your API key

### Step 2: Configure API Key

Open the `.env` file in the project root and replace `your_api_key_here` with your actual API key:

```env
GEMINI_API_KEY=AIzaSyC...your_actual_key_here
```

**Important**: Never commit your `.env` file to version control! It's already in `.gitignore`.

### Step 3: Install Dependencies

```bash
flutter pub get
```

### Step 4: Run the App

```bash
flutter run
```

---

## 📱 Features

### ✨ Problem Input Methods

1. **📷 Camera Capture** - Take a photo of your math problem
2. **🖼️ Gallery Upload** - Select an existing image from your device
3. **⌨️ Text Input** - Type the problem manually

### 🎯 AI-Powered Learning Flow

The app follows a **hint-first approach** to encourage learning:

1. **Student inputs problem** (camera/gallery/text)
2. **AI extracts the problem** from image (if applicable)
3. **Student clicks "Get a Hint"** → Receives guidance without the answer
4. **Student tries to solve** using the hint
5. **If still stuck, clicks "Show Full Solution"** → Gets step-by-step breakdown
6. **Student learns** from the detailed explanation

---

## 🏗️ Project Structure

```
lib/
├── features/
│   └── problem_solver/
│       ├── data/
│       │   ├── models/
│       │   │   ├── problem_input.dart
│       │   │   └── solution_response.dart
│       │   └── datasources/
│       │       └── gemini_remote_datasource.dart
│       └── presentation/
│           ├── providers/
│           │   └── problem_solver_provider.dart
│           └── screens/
│               └── problem_solver_screen.dart
```

---

## 🎨 UI/UX Highlights

- **Game-like Design**: Minecraft + Clash of Clans inspired blocky aesthetics
- **Smooth Animations**: Flutter Animate for delightful interactions
- **Color-coded Feedback**:
  - 💡 Yellow for hints
  - ✅ Green for solutions
  - ❌ Red for errors
- **Step-by-step Visualization**: Numbered steps with clear explanations

---

## 🔧 Technical Stack

- **Framework**: Flutter 3.2+
- **State Management**: Riverpod
- **AI**: Google Gemini API (gemini-1.5-flash)
- **Image Handling**: image_picker
- **Animations**: flutter_animate
- **Environment Config**: flutter_dotenv

---

## 📝 Usage Example

### Example 1: Camera Capture

1. Open Problem Solver from dashboard
2. Tap "📷 Camera"
3. Take photo of math problem
4. AI extracts the problem text
5. Click "💡 Get a Hint First"
6. Try solving with the hint
7. If needed, click "📖 Show Full Solution"

### Example 2: Text Input

1. Open Problem Solver
2. Type: "Solve for x: 2x + 5 = 15"
3. Click "💡 Get a Hint First"
4. Receive hint: "Think about isolating x. What operation would you use to move the 5 to the other side?"
5. If stuck, get full solution with steps

---

## 🔐 Security & Privacy

- ✅ API keys stored in `.env` (not committed to git)
- ✅ Images processed locally before sending to API
- ✅ No user data stored on servers
- ✅ All processing happens on-device or via secure API calls

---

## 🐛 Troubleshooting

### "GEMINI_API_KEY not found"
- Make sure you created the `.env` file in the project root
- Verify the API key is set correctly
- Run `flutter clean` and `flutter pub get`

### Camera/Gallery not working
- **Android**: Check that permissions are granted in device settings
- **iOS**: Ensure Info.plist has camera/photo library usage descriptions

### Image analysis fails
- Ensure the image is clear and well-lit
- Try typing the problem manually instead
- Check your internet connection

---

## 📚 API Reference

### Gemini Models Used

- **gemini-1.5-flash**: For text analysis, hints, and solutions
- **gemini-1.5-flash**: For image analysis and problem extraction

### Key Methods

```dart
// Get hint without revealing answer
Future<String> getHint(String problem)

// Get full step-by-step solution
Future<Map<String, dynamic>> getSolution(String problem)

// Extract problem from image
Future<String> analyzeImage(String imagePath)
```

---

## 🎯 Future Enhancements

- [ ] XP rewards for solving problems
- [ ] Problem history tracking
- [ ] Difficulty level detection
- [ ] Subject categories (Algebra, Geometry, Calculus)
- [ ] Voice input for problems
- [ ] LaTeX rendering for complex equations
- [ ] Offline mode with cached solutions
- [ ] Multiplayer challenges

---

## 📄 License

This project is part of the HomeworkBuddy learning platform.

---

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

---

## 📞 Support

For issues or questions:
- Check the [GEMINI_INTEGRATION_GUIDE.md](GEMINI_INTEGRATION_GUIDE.md)
- Review the troubleshooting section above
- Open an issue on GitHub

---

**Happy Learning! 🚀**
