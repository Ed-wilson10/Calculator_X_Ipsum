# Calculator X Ipsum

A Flutter app built to learn state management, HTTP and routing by hand: a working calculator, plus two screens that fetch filler text from public APIs.

**Try it in the browser:** https://calc-lorem-app.netlify.app/
**Download the Android app:** [latest release](https://github.com/Ed-wilson10/Calculator_X_Ipsum/releases/latest)

## What it does

**Calculator**

- Chained arithmetic with `+ - × ÷` and decimals, e.g. `12 + 5 × 3` then `=`
- Clear, backspace, and the three unary operations `√`, `x²`, `1/x`
- The expression sits above the result, so you can see what you typed
- Expressions are parsed with `math_expressions` rather than evaluated by hand, which keeps operator precedence correct
- Errors are handled: dividing by zero or taking the root of a negative number shows `Error` instead of crashing

**Filler text screens**

- Lorem Ipsum, fetched from the Hipsum API
- Bacon Ipsum, fetched from baconipsum.com
- Both show a loading state, an error state, and a retry button

## Built with

| | |
|---|---|
| Flutter 3.47 · Dart 3.13 | |
| `provider` | `ChangeNotifier` for state, `context.watch` to rebuild the display, `context.read` for actions |
| `math_expressions` | Parsing and evaluating the expression string |
| `http` | The two API calls |
| `google_fonts` | Orbitron in the drawer |

No state library beyond Provider, no routing package, no backend.

## Project structure

```
lib/
  main.dart                      MultiProvider + MaterialApp.router
  routing/
    app_router.dart              RouterDelegate + RouteInformationParser
  data/
    services/lorem_service.dart  the two HTTP calls
  ui/
    calculator/                  provider + screen + buttons
    lorem/                       provider + both text screens
    core/app_drawer.dart         drawer navigation
```

The routing is written by hand with `RouterDelegate` and `RouteInformationParser` (`/`, `/lorem`, `/bacon`) instead of `go_router`, on purpose. It is the part most people never look at, and building it once makes what the package does obvious.

## Run it

```bash
flutter pub get
flutter run
```

## Build it

```bash
# web: output in build/web
flutter build web --release

# android: output in build/app/outputs/flutter-apk/app-release.apk
flutter build apk --release
```

The web build runs the same code as the APK. Both APIs send `Access-Control-Allow-Origin: *`, which is what lets the browser call them from a different origin; without that header the app would work on Android and fail on the web.

## Notes

- The app is a learning project, not a product. It is kept small so the whole thing fits in your head.
- First load of the web build is about 2.4 MB compressed, mostly the CanvasKit renderer. On mobile data it takes a couple of seconds.
