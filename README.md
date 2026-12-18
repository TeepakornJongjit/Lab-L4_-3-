# Lab L4 — Navigation design against requirements

Student ID: 67124875

The task app implements Home, Add, and Detail screens. Home owns the task list. Add returns a trimmed, non-empty `Task` to Home; Detail receives a task through its constructor and returns `true` only when Mark done is pressed. All three AppBars display student ID 67124875. Detail also logs `initState`, app pause, and disposal.

## Run

```sh
flutter pub get
flutter run
flutter test
```

## Submission files

The five Dart source files are copied to the required `67124875_L4_*.dart` filenames. `67124875_L4_answers.md` is the answer sheet. Before submission, fill in your name, repository link, actual test results, and lifecycle log, then capture the four required screenshots (`67124875_L4_S1.png` through `67124875_L4_S4.png`) using a device/emulator and your navigation map.
