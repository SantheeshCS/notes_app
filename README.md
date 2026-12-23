# My Notes

Create notes, group them under Work, Personal or Ideas, and search within the selected category. Switch between light and dark mode using the toolbar.

## Try it

Create a Work note called **Sprint review** and a Personal note called **Shopping**. Search for `sprint` under **All**, then switch to **Personal** to see how the filters combine. Notes are held in memory for the current session.

## Run locally

Install Flutter and start an emulator or connect a device. Check the setup with `flutter doctor`, then run the following commands.

```sh
git clone https://github.com/SantheeshCS/notes_app.git
cd notes_app
flutter pub get
flutter run
```

The interface and state logic are in [lib/main.dart](lib/main.dart). See [pubspec.yaml](pubspec.yaml) for dependencies and SDK requirements.
