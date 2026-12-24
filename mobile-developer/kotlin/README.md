# Suitmedia mobile test: Kotlin

Three screens: palindrome check, welcome, and a paged user list from
[reqres.in](https://reqres.in). Jetpack Compose, MVVM, Retrofit. Min SDK 21, target SDK 34.

## Run

1. Create an API key at [app.reqres.in/api-keys](https://app.reqres.in/api-keys).
2. Open this folder in Android Studio, which creates `local.properties`. Git ignores that file.
3. Add your key to it: `reqres.apiKey=YOUR_API_KEY`
4. Run the `app` configuration, or `./gradlew installDebug`.

## Check

```sh
./gradlew lintDebug testDebugUnitTest
```

## Structure

```
Palindrome.kt     palindrome check, ignores case, spaces and punctuation
MainActivity.kt   navigation between the three screens
data/             User, Retrofit API, UserRepository
ui/               theme, shared components, SessionViewModel (name, selected user)
ui/first, second  screens
ui/third          screen and UsersViewModel (load, refresh, next page)
```

Compose 1.10 and later need min SDK 23, so the libraries are pinned to versions that support
min SDK 21. Poppins is licensed under the SIL Open Font License (`Poppins-OFL.txt`).
