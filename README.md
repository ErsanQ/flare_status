# 💎 FlareStatus

<p align="center">
  <img src="screenshots/loading.png" width="300" alt="Loading State" />
  <img src="screenshots/error.png" width="300" alt="Error State" />
</p>

A sophisticated state management UI wrapper for the **Flare** ecosystem by ErsanQ.

Handle **Loading**, **Error**, **Success**, and **Empty** states with high-end animations, glassmorphism, and minimal code. Stop building repetitive feedback screens and focus on your business logic.

---

## ✨ Features

*   🧊 **Glass Loading**: Built-in `BackdropFilter` for a premium frosted glass overlay during loading.
*   🌊 **Seamless Transitions**: Smooth state switching with integrated `AnimatedSwitcher` and custom `LayoutBuilder`.
*   📦 **Ready-to-Use UI**: Professional default icons and messages for Error and Empty states.
*   🛠️ **Global Config**: Define your app's "vibe" once with `FlareStatusConfig` and use it everywhere.
*   💎 **Lightweight & Indispensable**: Zero heavy dependencies. Built purely on Flutter's core widgets.

---

## 🚀 Quick Start

Add to your `pubspec.yaml`:

```yaml
dependencies:
  flare_status:
    git:
      url: https://github.com/ErsanQ/flare_status.git
```

### Basic Usage

```dart
FlareStatusWrapper(
  state: _currentState, // loading, error, success, empty
  child: MyPrimaryContent(),
  onRetry: () => _fetchData(),
)
```

### Custom Builders

```dart
FlareStatusWrapper(
  state: _currentState,
  loadingBuilder: (context) => MyCustomLoader(),
  errorBuilder: (context) => MyCustomErrorScreen(),
  child: MyPrimaryContent(),
)
```

---

## 📐 Best Practices

1.  **Global Styling**: Initialize a `FlareStatusConfig` at the root of your app or pass it to individual wrappers to maintain consistent blur intensity and colors.
2.  **Keyed Success**: The `FlareStatusWrapper` automatically manages keys for transitions to ensure animations trigger correctly when switching between states and children.
3.  **State Logic**: Keep your state logic in a ViewModel or Controller and simply map it to `FlareState` for the wrapper.

---

## 📜 License

MIT License - Copyright (c) 2026 ErsanQ.

*Crafted for luxury by ErsanQ.*
