<p align="center">
  <h1 align="center">Calculator</h1>
  <p align="center">
    A classic CASIO-style calculator built entirely with SwiftUI
  </p>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Swift-5.0-orange?style=flat-square&logo=swift" alt="Swift 5.0" />
  <img src="https://img.shields.io/badge/iOS-15.0+-blue?style=flat-square&logo=apple" alt="iOS 15.0+" />
  <img src="https://img.shields.io/badge/SwiftUI-blue?style=flat-square&logo=swift&logoColor=white" alt="SwiftUI" />
  <img src="https://img.shields.io/github/license/alishkumar/Calculator?style=flat-square" alt="License" />
  <img src="https://img.shields.io/github/stars/alishkumar/Calculator?style=flat-square" alt="Stars" />
</p>

---

## Screenshots

<p align="center">
  <img src="https://raw.githubusercontent.com/alishkumar/Calculator/master/Calculator/Resources/screenshots/1.PNG?v=20260519" width="250" alt="Light Theme" />
  &nbsp;&nbsp;&nbsp;
  <img src="https://raw.githubusercontent.com/alishkumar/Calculator/master/Calculator/Resources/screenshots/2.PNG?v=20260519" width="250" alt="Light Theme with Computation" />
  &nbsp;&nbsp;&nbsp;
  <img src="https://raw.githubusercontent.com/alishkumar/Calculator/master/Calculator/Resources/screenshots/3.PNG?v=20260519" width="250" alt="Dark Theme" />
</p>

<p align="center">
  <em>Light Theme &nbsp;&bull;&nbsp; Computation &nbsp;&bull;&nbsp; Dark Theme</em>
</p>

## Features

- **Basic Arithmetic** — Addition, subtraction, multiplication, and division
- **Calculator-Style Percentage** — Supports inputs like `500-30%= 350`
- **Editable Display** — Edit numbers/operators directly, with a two-line scrollable display
- **Delete Key** — Remove the last input with the `<-` button
- **Decimal Support** — Full floating-point number input
- **CASIO-Inspired Design** — Classic calculator aesthetic with custom display shape
- **Light & Dark Themes** — Adapts seamlessly to system appearance
- **Custom Typography** — Poppins and Eurostile Extended Black fonts for a distinctive look
- **Smooth Animations** — Satisfying button press effects and result transitions
- **Responsive Layout** — Adapts to different screen sizes using GeometryReader
- **Zero Dependencies** — Pure SwiftUI and Foundation, nothing else

## Requirements

| Platform | Minimum Version |
|----------|----------------|
| iOS      | 15.0+          |
| Swift    | 6.0            |
| Xcode    | 26.2+          |

## Getting Started

```bash
# Clone the repository
git clone https://github.com/alishkumar/Calculator.git

# Open in Xcode
cd Calculator
open Calculator.xcodeproj
```

Select your target device or simulator and hit **Run** (⌘R). No package resolution needed — the project has zero external dependencies.

## Architecture

The project follows the **MVVM (Model-View-ViewModel)** pattern for clean separation of concerns.

```
Calculator/iOS/Code/
├── Features/Main/
│   ├── Models/
│   │   ├── DialPad.swift          # Button identifiers (0-9, operators)
│   │   └── Operation.swift        # Operation types enum
│   ├── ViewModels/
│   │   └── MainViewModel.swift    # Calculator logic & state
│   └── Views/
│       ├── MainView.swift         # Root calculator view
│       ├── CalculatorButtons.swift # Button grid layout
│       └── Support Views/
│           ├── DisplayView.swift   # Number display
│           └── CalculatorPad.swift # Individual button component
└── Common/
    ├── Controllers/               # App entry point
    ├── Extensions/                # Foundation helpers
    └── Utils/                     # Colors, font management
```

| Layer      | Responsibility |
|------------|---------------|
| **Models** | Define calculator buttons and operation types as enums |
| **ViewModel** | Manages calculator state, editable expressions, percentages, and evaluates expressions via `NSExpression` |
| **Views** | Declarative SwiftUI components with custom shapes and animations |

## Contributing

Contributions are welcome! Here's how to get started:

1. **Fork** the repository
2. **Create** a feature branch (`git checkout -b feature/amazing-feature`)
3. **Commit** your changes (`git commit -m 'Add amazing feature'`)
4. **Push** to the branch (`git push origin feature/amazing-feature`)
5. **Open** a Pull Request

### Ideas for Contributions

- Scientific calculator mode (sin, cos, tan, log)
- Calculation history view
- Haptic feedback on button presses
- iPad-optimized layout
- Home screen widget extension
- Additional calculator themes

## License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.

## Author

**Alish Kumar** — (https://github.com/alishkumar)

<p align="center">
  <a href="https://www.linkedin.com/in/alishkumar/">
    <img src="https://img.shields.io/badge/LinkedIn-0A66C2?style=flat-square&logo=linkedin&logoColor=white" alt="LinkedIn" />
  </a>
</p>

---

<p align="center">
  If you found this project useful, please consider giving it a star!<br/>
  <a href="https://github.com/alishkumar/Calculator/stargazers">
    <img src="https://img.shields.io/github/stars/alishkumar/Calculator?style=social" alt="GitHub Stars" />
  </a>
</p>
