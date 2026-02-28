# My To-Do List App 📝

---

## 📱 App Preview

A modern, interactive To-Do List app built with **Flutter** featuring animated checkboxes, undo delete, pending badge counter, bottom navigation, and a clean purple design system.

---

## 🗂️ Project Structure

```
lib/
├── main.dart                        ← App entry point + theme
├── constants/
│   └── app_constants.dart           ← All colors & strings
├── models/
│   └── goal_model.dart              ← Goal data model
├── screens/
│   └── todo_screen.dart             ← Main screen (2 states + handler)
└── widgets/
    ├── goal_input_row.dart          ← TextField + Add button
    ├── goal_item.dart               ← Animated goal list item
    ├── bottom_nav_bar.dart          ← Bottom navigation bar
    └── empty_state.dart             ← Empty list illustration
```

---

## ✅ Assignment Requirements Met

| Requirement | Implementation |
|---|---|
| Title Text | AppBar `Text` with `GoogleFonts.poppins` |
| TextInput | `TextField` with rounded style + `TextEditingController` |
| Add Button | Full-width `ElevatedButton.icon` calling `_addGoal()` |
| FlatList (scrolling) | `ListView.builder` inside `SingleChildScrollView` |
| State: input text | `_inputText` String – updated via `onChanged` |
| State: goals list | `_goals` List\<Goal\> – updated in `_addGoal()` |
| Button handler | `_addGoal()` validates, appends goal, clears input |

---

## ✨ Interactive Features

- **Tap checkbox** → Animates to purple ✓, text gets strikethrough
- **Tap delete** → Removes item + shows **Undo** snackbar
- **Pending badge** → Live count of incomplete goals
- **Clear All** → Confirmation dialog before clearing
- **Bottom Nav Bar** → Tasks / Calendar / Stats / Settings tabs
- **Empty state** → Friendly illustration when list is empty

---

## 🎨 Color Palette

| Color | Hex | Usage |
|---|---|---|
| Vivid Purple | `#7C3AED` | Primary – buttons, checkboxes, active nav |
| Deep Violet | `#5B21B6` | Hover/pressed states, snackbar |
| Soft Lavender | `#EDE9FE` | Badge background, avatar bg, empty state |
| Light Purple | `#A78BFA` | Completed text, subtle accents |
| Light Grey | `#F5F5F5` | Screen background |
| Input Grey | `#F0F0F5` | TextField fill |
| White | `#FFFFFF` | Cards, AppBar, BottomNav |

---

## 🔤 Fonts

- **Poppins** (Google Fonts) – Used throughout the entire app  
  *(via `google_fonts: ^6.1.0`)*

---

## 🚀 How to Run

```bash
# 1. Get dependencies
flutter pub get

# 2. Run on device/emulator
flutter run
```

---

## 🔗 Links

- **FlutLab Live Demo:** [Open in FlutLab](https://flutlab.io/editor/8b245bff-a002-4a0f-8ddc-cc251b44d6a2)  
  `https://flutlab.io/editor/8b245bff-a002-4a0f-8ddc-cc251b44d6a2`
- **Video Demo:** [Add your 2-min video link here]

---

*Submitted by: **Ahmed Shaban Ragab Mohamed** — Helwan University (FEHU)*