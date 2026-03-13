//
//  MainTabView.swift
//  Sneaker Closet
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            ReleasesView()
                .tabItem {
                    Label("Releases", systemImage: "calendar")
                }
            CollectionView()
                .tabItem {
                    Label("My Closet", systemImage: "shoeprints.fill")
                }
        }
        .tint(.orange)
    }
}

#Preview {
    MainTabView()
        .environmentObject(CollectionStore())
        .environmentObject(ReleasesStore())
}
