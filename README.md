# FocusFlow

A full-stack iOS task manager built with UIKit and Swift.

![Platform](https://img.shields.io/badge/platform-iOS-blue)
![Language](https://img.shields.io/badge/language-Swift-orange)
![Status](https://img.shields.io/badge/status-In%20Progress-yellow)

## Features
- [x] Task list with priority levels (High / Medium / Low)
- [x] Add tasks with due date and priority picker
- [x] Navigation stack with UINavigationController
- [x] Custom UITableViewCell with priority indicator
- [x] Swipe to delete
- [x] Swipe to undo / complete
= [x] Empty state view
- [ ] REST API with Node.js + Express
- [ ] JWT authentication + Keychain storage
- [ ] Offline support with Core Data

## Tech Stack
**iOS**
- UIKit (programmatic UI, no SwiftUI)
- Auto Layout with NSLayoutConstraint
- MVC architecture
- Delegation pattern for screen communication

**Backend** *(Phase 3 — in progress)*
- Node.js + Express
- PostgreSQL
- JWT authentication

## Architecture
FocusFlow follows MVC (Model-View-Controller), the pattern
native to UIKit development.

## Requirements
- Xcode 15+
- iOS 16+
- Swift 5.9+

## Getting Started
1. Clone the repo
2. Open `FocusFlow.xcodeproj` in Xcode
3. Hit Cmd+R to run on simulator
