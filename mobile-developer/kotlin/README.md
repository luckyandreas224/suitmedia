# Suitmedia mobile test: Kotlin

Name: Lucky Andreas

Email: lucky.andreas@binus.ac.id

## Question 1

For Android Native : Use kotlin with XML View,  min SDK is 21 and target SDK 34 (Use XML for the test but have xperience with Jetpack Compose is a plus)

- Language: Kotlin
- UI: Jetpack Compose
- Min SDK 21, target SDK 34
- Architecture: MVVM

## Run

Open this folder in Android Studio and run the `app` configuration, or:

```sh
./gradlew installDebug
```

## Structure

```
app/src/main/java/com/luckyandreas/suitmedia/
  Palindrome.kt     palindrome check, ignores case, spaces and punctuation
  MainActivity.kt   navigation between the three screens
  data/             User, Retrofit API, UserRepository
  ui/               theme, shared components, SessionViewModel (name, selected user)
  ui/first, second  screens
  ui/third          screen and UsersViewModel (load, refresh, next page)
```

## Screenshots

| Screen 1 | Screen 2 | Screen 3 |
| --- | --- | --- |
| <img src="docs/screen-1.png" width="240" alt="First screen with a name and a sentence filled in"> | <img src="docs/screen-2.png" width="240" alt="Second screen with a selected user"> | <img src="docs/screen-3.png" width="240" alt="Third screen with the user list"> |

## reqres.in API response

<img src="docs/reqres-dashboard.png" width="720" alt="reqres.in API Playground answering GET /api/users with status 200">
