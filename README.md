# True or False Quiz

An interactive educational quiz built with Flutter. Users answer seven illustrated general-knowledge questions in Arabic and receive immediate feedback and a final score.

## Features

- Seven Arabic true-or-false questions
- Question-specific illustrations
- Correct and incorrect answer indicators
- Final score and quiz restart
- A question model and question bank separated from the interface

## Preview assets

The images below are example question assets, not screenshots of the running application.

| Example question image 1 | Example question image 2 |
| --- | --- |
| <img src="images/image-1.jpg" width="180" alt="Example question asset 1"> | <img src="images/image-2.jpg" width="180" alt="Example question asset 2"> |

## Technology

- Flutter and Dart
- Material Design widgets
- Object-oriented programming
- `rflutter_alert` for the final score dialog

## Getting started

Install Flutter with a Dart SDK compatible with the project's `^3.10.0` requirement.

```bash
git clone https://github.com/FahedDls/true_or_false_app.git
cd true_or_false_app
flutter pub get
flutter run
```

To run the application in a supported browser with Flutter's web tooling:

```bash
flutter run -d chrome
```

## Project structure

```text
lib/
  main.dart           User interface, scoring and quiz interaction
  question_bank.dart  Question collection and quiz navigation
  questions.dart      Question model
images/                Question illustrations
pubspec.yaml           Dependencies and asset configuration
```

## Development roadmap

- [ ] Move the question collection into a structured data file
- [ ] Improve right-to-left layout and responsive design
- [ ] Add question progress and answer explanations
- [ ] Improve quiz lifecycle and restart behavior
- [ ] Add automated tests
- [ ] Add screenshots and a playable web demo

## Project status

Learning project. Platform-specific builds and automated tests have not yet been verified for this documentation.

## Author

[FahedDls](https://github.com/FahedDls)
