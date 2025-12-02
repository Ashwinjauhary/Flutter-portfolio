# Flutter Portfolio App

A modern, feature-rich Flutter portfolio application showcasing advanced UI/UX design with glassmorphism, animations, and responsive layouts.

## 🚀 Features

### Core Features
- **Modern Storytelling UI** - Clean, professional design with smooth transitions
- **Local JSON Data** - All data stored locally, no backend required
- **3D Hero Animation** - Interactive profile header with floating tech icons
- **Smooth Parallax Scroll** - Dynamic scrolling effects
- **Glassmorphism Cards** - Modern glass-morphic UI elements
- **Dynamic Skill Bars** - Animated progress indicators
- **Swipable Project Carousel** - 3D project showcase
- **Tap-to-Expand Certificates** - Interactive certificate viewer
- **Contact Section** - Direct email, call, and social media integration
- **Dark/Light Mode Toggle** - Complete theme switching

### Advanced Features
- **AI Avatar Screen** - Profile with floating particle effects
- **Auto-theme Based on Time** - Automatic theme switching
- **Liquid Swipe Animations** - Smooth screen transitions
- **Hero Transitions** - Seamless navigation animations
- **Animated Page Routes** - Fade, slide, and scale effects
- **Neon Glow Effects** - Futuristic UI elements
- **Scroll-triggered Animations** - Content animates on scroll
- **Offline-first Architecture** - Works completely offline

## 📱 Screens

1. **Home Screen** - Parallax hero section with profile overview
2. **About Screen** - Timeline-based education and goals
3. **Skills Screen** - Categorized skill bars with filtering
4. **Projects Screen** - 3D carousel with detailed project views
5. **Certificates Screen** - Masonry grid with fullscreen viewer
6. **Contact Screen** - Interactive contact form and quick actions

## 🛠 Tech Stack

### Core Technologies
- **Flutter 3.x** - Modern cross-platform framework
- **Dart** - Programming language
- **Provider** - State management
- **Local JSON** - Data storage

### UI & Animations
- **flutter_animate** - GSAP-like animations
- **Rive** - Interactive hero animations
- **Lottie** - Decorative animations
- **animated_text_kit** - Typing effects
- **liquid_swipe** - Intro screen animations
- **transformer_page_view** - 3D carousel
- **shimmer** - Loading effects

### UI Components
- **glassmorphism** - Glass-morphic effects
- **go_router** - Navigation
- **cached_network_image** - Image caching
- **qr_flutter** - QR code generation

### Utilities
- **url_launcher** - External links
- **package_info_plus** - App information
- **json_annotation** - JSON serialization

## 📁 Project Structure

```
lib/
├── main.dart
├── config/
│   ├── theme.dart
│   ├── app_colors.dart
│   └── styles.dart
├── data/
│   ├── profile.dart
│   ├── projects.dart
│   ├── skills.dart
│   └── certificates.dart
├── models/
│   ├── profile_model.dart
│   ├── project_model.dart
│   ├── skill_model.dart
│   └── certificate_model.dart
├── screens/
│   ├── home_screen.dart
│   ├── about_screen.dart
│   ├── skills_screen.dart
│   ├── projects_screen.dart
│   ├── certificates_screen.dart
│   └── contact_screen.dart
├── widgets/
│   ├── glass_card.dart
│   ├── skill_bar.dart
│   ├── project_card.dart
│   ├── section_title.dart
│   ├── profile_header.dart
│   ├── animated_button.dart
│   ├── navigation_bar.dart
│   └── theme_toggle.dart
assets/
├── images/
├── lottie/
├── rive/
└── certs/
```

## 🎨 Design System

### Colors
- **Primary**: Indigo/Purple gradient
- **Secondary**: Blue/Purple gradient  
- **Accent**: Pink/Orange gradient
- **Neon**: Blue, Purple, Pink, Green
- **Dark/Light**: Complete theme support

### Typography
- **Poppins** font family
- **6 text styles** from display to caption
- **Consistent spacing and hierarchy**

### Components
- **Glass Cards** - Transparent, blurred containers
- **Neon Cards** - Glowing, futuristic elements
- **Animated Buttons** - Interactive with hover states
- **Skill Bars** - Progress indicators with keywords
- **Project Cards** - 3D tilt effects

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (>=3.10.0)
- Dart SDK (>=3.0.0)
- Android Studio / VS Code
- Android / iOS emulator or device

### Installation

1. Clone the repository:
```bash
git clone https://github.com/ashwinjauhary/flutter-portfolio.git
cd flutter-portfolio
```

2. Install dependencies:
```bash
flutter pub get
```

3. Generate JSON serialization:
```bash
flutter packages pub run build_runner build
```

4. Run the app:
```bash
flutter run
```

### Configuration

1. **Update Profile Data**:
   - Edit `lib/data/profile.json` with your information
   - Update `lib/data/projects.json` with your projects
   - Modify `lib/data/skills.json` with your skills
   - Add certificates to `lib/data/certificates.json`

2. **Add Assets**:
   - Add profile image to `assets/images/`
   - Add project screenshots to `assets/images/`
   - Add certificate images to `assets/certs/`
   - Add Lottie animations to `assets/lottie/`

3. **Customize Theme**:
   - Modify colors in `lib/config/app_colors.dart`
   - Update styles in `lib/config/styles.dart`
   - Adjust theme in `lib/config/theme.dart`

## 📱 Platform Support

- **Android** - Full support
- **iOS** - Full support
- **Web** - Full support
- **Desktop** - Experimental support

## 🔧 Customization

### Adding New Screens
1. Create screen in `lib/screens/`
2. Add to `_screens` list in `main.dart`
3. Update navigation bar

### Adding New Widgets
1. Create widget in `lib/widgets/`
2. Import and use in screens
3. Follow existing naming conventions

### Modifying Animations
- Adjust timing in `.animate()` calls
- Modify curves and delays
- Add new animation effects

## 🎯 Performance

- **60 FPS** animations
- **Optimized** image loading
- **Lazy loading** for content
- **Memory efficient** state management
- **Smooth scrolling** performance

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Open a Pull Request

## 📞 Contact

- **Portfolio**: https://ashwinjauhary.github.io
- **GitHub**: https://github.com/ashwinjauhary
- **LinkedIn**: https://linkedin.com/in/ashwinjauhary
- **Email**: ashwin@example.com

---

Made with ❤️ using Flutter
