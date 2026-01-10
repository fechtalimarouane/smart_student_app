# 📚 Smart Student Assistant

Smart Student Assistant is a Flutter mobile application designed to help students manage and navigate their academic environment efficiently. The app provides an intuitive interface, access to essential academic tools, and a chatbot for support.

# 📝 Features

Home Page: Welcome message and brief introduction.

Profile Page: Displays student avatar, name, and email.

Settings Page: Options for dark mode (static) and notifications.

About Page: Provides information about the app and educational context.

Chatbot Page: Interactive chatbot connected to a REST API.

API REST Page: Consumes an external API and displays posts in a card layout.

Global Theme: Consistent professional theme across the app.

Side Drawer Navigation: Easy access to all pages from a left-side menu.

# 🎨 Theme & Design

Dark theme with light black background (0xFF121212) for comfortable reading.

Text and card colors use a global theme — no hardcoded colors.

Clean UI design inspired by modern apps.

# 🛠️ Technologies & Packages

Flutter & Dart: Front-end development.

Retrofit + Dio: For consuming REST APIs.

FutureBuilder & setState: State management without external packages.

Material 3: UI components and theming.

Assets: Includes student avatar images.

# 🔧 Setup & Installation

Clone the repository:

git clone https://github.com/zakaria-damouh/smart_student_app.git
cd smart_student_app


Install dependencies:

flutter pub get


Generate Retrofit API code:

flutter pub run build_runner build --delete-conflicting-outputs


Run the app on an emulator or device:

flutter run

# ⚡ Project Structure
lib/
├── models/           # Dart models for API data
├── pages/            # Screens (Home, Profile, Settings, About, Chatbot, Posts)
├── services/         # Retrofit API interfaces
├── theme/            # Colors, text styles, and global theme
├── widgets/          # Custom widgets like AppDrawer

# 📡 API Integration

Chatbot API: Connects via Retrofit + Dio for question/answer interaction.

Posts API: Consumes JSONPlaceholder API (https://jsonplaceholder.typicode.com/posts) to display posts in card format.

Error handling: Displays errors with messages using FutureBuilder.

Loading state: CircularProgressIndicator during API calls.

# 🧠 Notes

No external state management packages (Provider, Bloc, Riverpod, etc.) were used — state is managed using setState and FutureBuilder.

All colors and text styles are centralized in a global theme.


# 📝 License

This project is for educational purposes only.