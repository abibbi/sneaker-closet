//
//  SneakerClosetApp.swift
//  Sneaker Closet
//
//  Track releases, build your collection, find where to buy.
//

import SwiftUI

@main
struct SneakerClosetApp: App {
    @StateObject private var collectionStore = CollectionStore()
    @StateObject private var releasesStore = ReleasesStore()
    
    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environmentObject(collectionStore)
                .environmentObject(releasesStore)
        }
    }
}
