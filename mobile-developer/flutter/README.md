# Suitmedia mobile test: Flutter

Name: Lucky Andreas

Email: lucky.andreas@binus.ac.id

## Question 1

For Flutter: Use State Management (Provider, GetX or Bloc) and flutter version is 3.38 or above

- State management: Bloc
- Built with Flutter 3.50.4

## Run

```sh
flutter pub get
flutter run
```

## Structure

```
lib/
  palindrome.dart   palindrome check, ignores case, spaces and punctuation
  models/           User
  repositories/     REST calls to reqres.in
  cubits/           SessionCubit (name, selected user), UsersCubit (load, refresh, next page)
  screens/          first, second and third screen
  widgets/          shared app bar
```

## Screenshots

| Screen 1 | Screen 2 | Screen 3 |
| --- | --- | --- |
| <img src="docs/screen-1.png" width="240" alt="First screen with a name and a sentence filled in"> | <img src="docs/screen-2.png" width="240" alt="Second screen with a selected user"> | <img src="docs/screen-3.png" width="240" alt="Third screen with the user list"> |

## reqres.in API response

<img src="docs/reqres-dashboard.png" width="720" alt="reqres.in API Playground answering GET /api/users with status 200">
