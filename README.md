
# Podkes App 🎧

A Flutter-based mobile application that replicates the UI of a modern podcast app based on the provided Figma design. The app offers a visually appealing, interactive, and multi-language podcast experience with smooth navigation and efficient UI performance.

![Podkes App UI](assets/readme/preview.png)
---

## ✨ Features Implemented

This project successfully implements all core requirements and adds several advanced features to enhance the user experience.

-   **🌐 Multi-Language Support'** The app fully supports both **English** and **Arabic**, with an easy-to-use language switcher located in a navigation drawer.
-   **🎵 Interactive Audio Waveform Player'** An immersive player screen that visualizes the audio track with an interactive waveform, allowing users to see the sound as they listen and seek to different parts of the track.
-   **👤 Custom Profile Picture'** Users can personalize their profile by picking an image from their phone's gallery or taking a new photo with the camera.
-   **✨ Shimmer Loading Effect'** A smooth and professional shimmer animation is used as a placeholder while content like podcast lists and images are loading, improving the perceived performance.
-   **📱 Clean Navigation'** A persistent `BottomNavigationBar` allows for seamless navigation between the **Discover**, **Library**, and **Profile** screens.
-   ** modular UI with Custom Widgets'** The UI is built with reusability in mind, featuring several custom widgets'
    -   **Profile Options'** A reusable widget for displaying tappable options in the profile screen (e.g., "Change Theme," "Privacy").
    -   **Podcast Preview Card'** A custom-designed card to elegantly display individual podcast episodes in lists.
    -   **Playback History List'** A specialized widget to show a list of recently played episodes for easy access.
-   **⚠️ Logout Confirmation'** An `AlertDialog` is used to confirm that the user wants to log out, preventing accidental sessions ending.

---

## 🛠️ Packages Used

The following packages were key to building this application'

| Package                                                                | Description                                                      |
| ---------------------------------------------------------------------- | ---------------------------------------------------------------- |
| **`easy_localization`** | For implementing multi-language support (English & Arabic).      |
| **`image_picker`** | To allow users to select images from the gallery or camera.      |
| **`audio_waveforms`** | To generate and display the interactive audio waveform player.   |
| **`shimmer`** | For creating the elegant loading shimmer effect.                 |
| **`path_provider`** | To find the correct device directory for storing audio assets locally. |

---

## 📸 Screenshots & Demo


| Discover Screen (English)                           | Player Screen                                       | Profile Screen (Arabic)                             |
| --------------------------------------------------- | --------------------------------------------------- | --------------------------------------------------- |
| ![Discover Screen](assets/readme/main.png) | ![Player Screen](assets/readme/player.png) | ![Profile Screen](assets/readme/profile.png) |

---

---
| Live Demo   (ar/en)                         |
| --------------------------------------------------- |
| ![live demo](assets/readme/demo.gif) |
---

## 🚀 Getting Started

To get a local copy up and running, follow these simple steps.

### Prerequisites

-   Flutter SDK (version 3.x or higher)
-   An editor like VS Code or Android Studio.

### Installation

1.  **Clone the repository'**
    ```sh
    git clone https://github.com/Camp-management/podkes-app-73azn
    ```
2.  **Navigate to the project directory'**
    ```sh
    cd podkes-app-73azn
    ```
3.  **Install dependencies'**
    ```sh
    flutter pub get
    ```
4.  **Run the app'**
    ```sh
    flutter run
    ```

---

