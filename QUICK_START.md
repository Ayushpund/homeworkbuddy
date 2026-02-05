# ✅ Quick Start Checklist

Follow these steps to get the AI Math Problem Solver running:

## 1️⃣ Get Gemini API Key (5 minutes)

- [ ] Visit https://makersuite.google.com/app/apikey
- [ ] Sign in with your Google account
- [ ] Click "Create API Key"
- [ ] Copy the API key

## 2️⃣ Configure Environment (1 minute)

- [ ] Open the `.env` file in the project root
- [ ] Replace `your_api_key_here` with your actual API key
- [ ] Save the file

**Example:**
```env
GEMINI_API_KEY=AIzaSyC_your_actual_key_here_abc123
```

## 3️⃣ Install Dependencies (2 minutes)

- [ ] Open terminal in project directory
- [ ] Run: `flutter pub get`
- [ ] Wait for dependencies to download

## 4️⃣ Run the App (1 minute)

- [ ] Connect your device or start an emulator
- [ ] Run: `flutter run`
- [ ] Wait for app to build and launch

## 5️⃣ Test the Feature (5 minutes)

### Test Camera Capture
- [ ] Open the app
- [ ] Navigate to Problem Solver (from dashboard)
- [ ] Tap "📷 Camera"
- [ ] Take a photo of a math problem
- [ ] Verify problem is extracted

### Test Text Input
- [ ] Type a problem: "Solve for x: 2x + 5 = 15"
- [ ] Click "💡 Get a Hint First"
- [ ] Verify hint appears
- [ ] Click "📖 Show Full Solution"
- [ ] Verify step-by-step solution appears

### Test Gallery Upload
- [ ] Tap "🖼️ Gallery"
- [ ] Select an image with a math problem
- [ ] Verify problem is extracted

## 6️⃣ Verify Features

- [ ] Camera works
- [ ] Gallery works
- [ ] Text input works
- [ ] Hint provides guidance (not answer)
- [ ] Solution shows steps
- [ ] Final answer is highlighted
- [ ] Animations are smooth
- [ ] Reset button works

---

## 🎯 Quick Test Problems

Try these for testing:

1. **Simple**: `5 + 3 × 2 = ?`
2. **Algebra**: `Solve for x: 3x - 7 = 14`
3. **Fractions**: `1/2 + 1/3 = ?`
4. **Geometry**: `Find the area of a circle with radius 4 cm`

---

## ⚠️ Troubleshooting

### "GEMINI_API_KEY not found"
- Check that `.env` file exists in project root
- Verify API key is set correctly (no quotes needed)
- Run `flutter clean` then `flutter pub get`

### Camera permission denied
- Go to device Settings → Apps → HomeworkBuddy → Permissions
- Enable Camera and Storage permissions

### Image analysis fails
- Ensure good lighting
- Hold camera steady
- Make sure text is clear and readable
- Try typing the problem manually instead

### Slow response
- First API call may take 5-10 seconds (cold start)
- Subsequent calls should be faster (2-4 seconds)
- Check internet connection

---

## 📚 Documentation

For more details, see:
- **GEMINI_INTEGRATION_GUIDE.md** - Complete integration guide
- **README.md** - Project overview
- **TEST_EXAMPLES.md** - Test cases and examples
- **IMPLEMENTATION_SUMMARY.md** - What was built

---

## 🎉 You're Ready!

Once all checkboxes are complete, you have a fully functional AI-powered math problem solver!

**Enjoy learning! 🚀**
