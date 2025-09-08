# LifeBook - Flutter Mobile App

A Flutter application that simulates a life simulation game interface, allowing users to track different aspects of their virtual life including mood metrics, life logs, and various life activities.

## 📱 Features

- **Custom App Bar** with LifeBook branding
- **Person Profile** displaying character information and bank balance
- **Life Logs** showing age-based life entries and experiences
- **Interactive Bottom Action Bar** with multiple life categories:
  - Job management
  - Assets tracking
  - Relationships
  - Activities
  - Age progression (central button)
- **Mood Tracking Widget** with visual progress bars for:
  - Happiness 😄
  - Health ❤️
  - Smarts 🧠
  - Looks 🤩

## 🏗️ Project Structure

```
lib/
├── main.dart                 # App entry point
├── pages/
│   └── home_page.dart       # Main home screen
└── widgets/
    ├── bottom_action_bar.dart    # Bottom navigation with circular buttons
    ├── custom_appbar.dart        # Custom branded app bar
    ├── lifelogs_widget.dart      # Life experience entries
    ├── mood_widget.dart          # Mood tracking bars
    └── person_widget.dart        # User profile display
```

## 🎨 UI Components

### Bottom Action Bar
- **Circular design** with a prominent central "Age" button
- **Left side actions**: Job (orange), Assets (teal)
- **Right side actions**: Relationships, Activities (both teal)
- **Elevated design** with shadow effects and dividers

### Mood Widget
- **Progress bars** showing percentage values
- **Color-coded** bars (green for good metrics, orange for low metrics)
- **Emoji indicators** for visual appeal
- **Dynamic text positioning** based on progress value

### Person Widget
- **Profile section** with character avatar and details
- **Country flag** and mood indicator
- **Bank balance** display
- **Character status** (e.g., "Unemployed")

## 📦 Dependencies

```yaml
dependencies:
  flutter: ^3.x.x
  flutter_screenutil: ^5.x.x  # Responsive UI scaling
  google_fonts: ^6.x.x        # Custom fonts (Inter, Jaro)
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.0 or higher)
- Dart SDK
- Android Studio / VS Code
- Android/iOS device or emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd project
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Add required assets**
   Create an `assets/icons/` directory and add:
   - `top_icon.png` - App logo icon
   - `person_icon.png` - Character avatar
   - `usa_icon.png` - Country flag
   - `smile_icon.png` - Mood indicator

4. **Update pubspec.yaml**
   ```yaml
   flutter:
     assets:
       - assets/icons/
   ```

5. **Run the application**
   ```bash
   flutter run
   ```

## 🎯 Key Features Implementation

### Responsive Design
- Uses `flutter_screenutil` for consistent scaling across devices
- Design size: 375x812 (iPhone X dimensions)
- All dimensions use `.w`, `.h`, `.sp` extensions for responsiveness

### Color Scheme
- **Primary Blue**: `#0058A0` (buttons, text)
- **Orange Accent**: `#FC7001` (job button, low metrics)
- **Teal Accent**: `#00DDD8` (action buttons)
- **Green**: `#50B948` (age button), `#289A3A` (good metrics)
- **Red Header**: `#E53317` (app bar background)
- **Yellow Accent**: `#FEF301` (app title)

### Typography
- **App Title**: Jaro font family
- **Body Text**: Inter font family
- Various font weights (w300, w400, w600, w700, w800)

## 📐 Design Specifications

### Screen Layout
- **Safe Area**: Ensures content doesn't overlap with system UI
- **Scrollable**: ListView for vertical scrolling
- **Fixed Bottom Bar**: Positioned action bar with Stack layout

### Component Dimensions
- **Age Button**: 95x95 circular button with shadow
- **Action Buttons**: 31x31 circular buttons
- **Progress Bars**: 230w x 20h with dynamic text positioning

## 🔧 Customization

### Adding New Mood Metrics
```dart
barWidget(
  label: 'New Metric',
  emoji: '🆕',
  value: 0.75,
  color: Color(0xFF289A3A),
)
```

### Adding New Action Buttons
```dart
actionButton(
  icon: Icons.new_icon,
  label: 'New Action',
  isOrange: false, // or true for orange color
)
```

## 📱 Screenshots

*Add screenshots of your app here showing:*
- Home screen overview
- Bottom action bar interaction
- Mood tracking display
- Person profile section

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/new-feature`)
3. Commit your changes (`git commit -am 'Add new feature'`)
4. Push to the branch (`git push origin feature/new-feature`)
5. Create a Pull Request

## 🐛 Known Issues

- Asset images need to be provided separately
- No backend integration currently implemented
- Static data used for demonstration purposes

## 📞 Support

For support, email [muhammadfazlulkarimrafi@gmail.com] or create an issue in the GitHub repository.

---

**Built with Flutter 💙**