# Calculator X Ipsum

A Flutter mobile app built as a learning project to understand the fundamentals of mobile app development.

## Features

- **Calculator** — Perform basic and advanced calculations
  - Addition, Subtraction, Multiplication, Division
  - Square root, Square, Reciprocal
  - Backspace and Clear
  - Real math expression evaluation using `math_expressions` package

- **Lorem Ipsum Fetcher** — Fetch random placeholder text from the Lorem Ipsum API

- **Bacon Ipsum Fetcher** — Fetch random placeholder text from the Bacon Ipsum API

## Architecture

lib/
├── main.dart
├── ui/
│   ├── core/
│   │   └── app_drawer.dart
│   ├── calculator/
│   │   ├── calculator_provider.dart
│   │   └── calculator_screen.dart
│   └── lorem/
│       ├── lorem_provider.dart
│       ├── lorem_screen.dart
│       └── bacon_screen.dart
├── data/
│   └── services/
│       └── lorem_service.dart
└── routing/
└── app_router.dart

## Tech Stack

- **Flutter** — UI framework
- **Dart** — Programming language
- **Provider** — State management (ChangeNotifier)
- **Navigator 2.0** — Routing and navigation
- **http** — API calls
- **math_expressions** — Expression evaluation
- **google_fonts** — Custom fonts

## State Management

Uses Provider with ChangeNotifier pattern:
- `CalculatorProvider` — manages calculator state
- `LoremProvider` — manages lorem and bacon ipsum state

## Navigation

Uses Flutter Navigator 2.0 with three routes:
- `/` — Calculator screen
- `/lorem` — Lorem Ipsum screen
- `/bacon` — Bacon Ipsum screen

## APIs Used

- Lorem Ipsum — https://loremipsum.io/api/
- Bacon Ipsum — https://baconipsum.com/api/

## Getting Started

1. Clone the repo
2. Run `flutter pub get`
3. Run `flutter run`

## Developer

Built by Sey as my first project as an intern at GIT PLUS Limited