# Suitmedia mobile test: Flutter

Three screens: palindrome check, welcome, and a paged user list from
[reqres.in](https://reqres.in). Flutter 3.38 or above, state management with Bloc (Cubit).

## Run

1. Create an API key at [app.reqres.in/api-keys](https://app.reqres.in/api-keys).
2. Copy `env.example.json` to `env.json` and put the key in it. Git ignores `env.json`.
3. Run:

```sh
flutter pub get
flutter run --dart-define-from-file=env.json
```

## Check

```sh
flutter analyze
flutter test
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

Poppins is licensed under the SIL Open Font License (`assets/fonts/OFL.txt`).
