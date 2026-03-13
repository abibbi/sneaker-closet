# Sneaker Closet

An iOS app to **track sneaker releases** and build your **personal collection** with quick links to **where to buy**.

## Features

- **Releases** — View upcoming and past sneaker releases. Add your own releases with name, brand, colorway, date, and retail price.
- **My Closet** — Your saved sneakers. Add from any release with one tap (or swipe).
- **Where to buy** — From a sneaker’s detail screen, open search links for Nike, StockX, GOAT, eBay, and Google Shopping.

## Requirements

- **Xcode 15+** (on macOS)
- **iOS 17+** deployment target

## Setup (on Mac)

1. **Open in Xcode**
   - Copy the `SneakerCloset` folder to your Mac (or use the same folder from iCloud/OneDrive).
   - In Xcode: **File → New → Project**.
   - Choose **App** under iOS.
   - Product Name: `Sneaker Closet`
   - Interface: **SwiftUI**
   - Language: **Swift**
   - Uncheck Core Data and Include Tests.
   - Save the project in the same folder as the existing `SneakerCloset` source folder (or replace the default app folder with the one from this repo).

2. **Add the source files**
   - In the Project Navigator, delete the default `ContentView.swift` if Xcode created one.
   - Right‑click the app target group → **Add Files to "Sneaker Closet"**.
   - Add the entire `SneakerCloset` source folder (the one that contains `SneakerClosetApp.swift`, `Models`, `Stores`, `Views`).
   - Leave **Copy items if needed** unchecked if the files are already in the project directory.
   - Ensure your app target is checked for all added files.

3. **Ensure the app entry point is correct**
   - The main entry point is `SneakerClosetApp.swift` (with `@main`). If Xcode created another `@main` file, remove the `@main` attribute from the duplicate so only `SneakerClosetApp` has it.

4. **Run**
   - Select a simulator or device and press **Run** (⌘R).

## Project structure

```
SneakerCloset/
├── SneakerClosetApp.swift    # App entry point
├── Models/
│   ├── Sneaker.swift         # Model + "where to buy" URLs
│   └── SneakerRelease.swift  # Release with date
├── Stores/
│   ├── CollectionStore.swift # Your closet (persisted)
│   └── ReleasesStore.swift   # Releases list (sample + custom)
└── Views/
    ├── MainTabView.swift     # Tabs: Releases | My Closet
    ├── ReleasesView.swift    # Releases list + add from here
    ├── CollectionView.swift  # Your saved sneakers
    ├── SneakerDetailView.swift  # Detail + where to buy
    └── AddReleaseView.swift  # Form to add a release
```

## Data

- **Collection** is saved on device with `UserDefaults` (survives app restarts).
- **Releases** start with sample data; custom releases you add are in memory for the current session (you can later add persistence for them if you want).

## Customization

- **Buy links**: Edit `Sneaker.buyOptions()` in `Models/Sneaker.swift` to change or add retailers.
- **Brands**: Edit the `brands` array in `Views/AddReleaseView.swift` for the add-release picker.

Enjoy building your sneaker closet.
