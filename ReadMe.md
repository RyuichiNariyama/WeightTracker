# WeightTracker

Weight tracking iOS app built with SwiftUI.

---

## Overview

WeightTracker is an iOS app for recording and managing your body weight.  
It includes the following features:

- Add and delete weight entries
- Display entries in chronological order
- Automatic calculation of weight change rates
- Set a target weight
- Show difference from target weight with color coding (Over: Red / Under: Blue + checkmark)
- Weight graph visualization (Line + Points)

---

## How to Use

1. Launch the app
2. Tap the `+` button on the top-right to add a weight entry
3. Tap the gear button on the top-left to set your target weight
4. Check the list to see weight progression, differences, and change rates
5. View the chart to visually track weight changes compared to your target

---

## Tech Stack

- Swift 5 / SwiftUI
- iOS 16+
- Charts framework for graph visualization
- UserDefaults for simple data storage

---

## Features

- Entries are automatically sorted by date
- Chart and List share the same data
- Difference from target weight is color-coded
- A checkmark is displayed when weight is under the target
- View weight change rates compared to the previous entry

---

## License

MIT License