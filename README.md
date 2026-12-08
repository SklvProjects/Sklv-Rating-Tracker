# Sklv Rating Tracker

[![Download on the App Store](https://img.shields.io/badge/App_Store-Download-blue?logo=apple)](https://apps.apple.com/app/id6745450908)
![Platform](https://img.shields.io/badge/Platform-iOS_15%2B_%7C_macOS_12%2B_(Mac_Catalyst)-lightgrey)
![Swift](https://img.shields.io/badge/Swift-6.3%2B-orange?logo=swift)
![License](https://img.shields.io/badge/License-MIT-green)

**Sklv Rating Tracker** is a fast, minimalist personal rating app for iOS and macOS. Instead of static screenshots or demo videos, feel free to download it directly from the [App Store](https://apps.apple.com/app/id6745450908) and experience it live.

## Overview

Originally built for personal everyday use—like standing in a grocery aisle trying to remember which brand of tea or cheese you loved last time—**Sklv Rating Tracker** lets you organize and score anything without category restrictions.

* **Precision Scoring:** Create custom lists and rate any item from **0.0 to 10.0** in **0.1** increments.
* **Visual & Text Context:** Attach an image for quick visual reference alongside personal text notes for every item.
* **Cross-Platform Experience:** Runs natively on **iOS 15+** and **macOS 12+** via **Mac Catalyst**.

## Privacy & Offline-First Design

Your lists belong strictly to you:

* **Zero Network Access:** Internet access is completely disabled at the app level.
* **No Data Collection:** Zero analytics, zero tracking, and zero third-party telemetry.
* **Private iCloud Sync:** All structured data stays locally in Core Data, image copies are stored in your local `Documents` directory, and syncing across your devices happens privately through your own **iCloud Drive**.
* **Universal Age Rating:** Rated for the lowest age bracket across all App Store regions worldwide.

## Technical Highlights

* **120+ FPS Scrolling & Manual Layout:** Built exclusively with **UIKit** using 100% **Manual Layout**. Every table view cell height and subview frame is pre-calculated and cached, keeping scrolling smooth at over 120 FPS.
* **Architecture & Code Quality:** Structured around the **MVP + Coordinator** pattern with strict adherence to **SOLID**, **KISS**, and **DRY** principles.
* **Modern Swift Concurrency:** Asynchronous workflows are powered by modern **Swift Concurrency** (`Task` and structured concurrency), written in **Swift 6.3+** (minimum toolchain **Xcode 26.6 / Swift 6.3**).
* **Zero Third-Party Dependencies:** Relies solely on native Apple frameworks and custom in-house Swift Package Manager modules available at [github.com/SklvPackages](https://github.com/SklvPackages).

## Author's Note

This project is a tribute to over 10 years of building iOS apps in Swift. Many architectural choices and layout techniques in this codebase will look intentionally old-school—that is by design. It pairs battle-tested, high-performance UIKit fundamentals with modern Swift Concurrency.

Every line of code in this application and its underlying SPM packages was written by hand without AI code generation; AI was used strictly as a code reviewer to audit for potential bugs.

## Documentation & License

* [Privacy Policy](PRIVACY.md)
* [Support](SUPPORT.md)
* Licensed under the [MIT License](LICENSE)
