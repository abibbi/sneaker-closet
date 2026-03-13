//
//  ReleasesView.swift
//  Sneaker Closet
//

import SwiftUI

struct ReleasesView: View {
    @EnvironmentObject var releasesStore: ReleasesStore
    @EnvironmentObject var collectionStore: CollectionStore
    @State private var showAddRelease = false
    
    var body: some View {
        NavigationStack {
            List {
                if !releasesStore.upcomingReleases.isEmpty {
                    Section("Upcoming") {
                        ForEach(releasesStore.upcomingReleases) { release in
                            NavigationLink(value: release.sneaker) {
                                ReleaseRow(release: release, isInCollection: collectionStore.isInCollection(release.sneaker))
                            }
                            .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                                if !collectionStore.isInCollection(release.sneaker) {
                                    Button {
                                        collectionStore.add(release.sneaker)
                                    } label: {
                                        Label("Add to Closet", systemImage: "plus.circle.fill")
                                    }
                                    .tint(.orange)
                                }
                            }
                        }
                    }
                }
                
                Section("Past Releases") {
                    ForEach(releasesStore.pastReleases) { release in
                        NavigationLink(value: release.sneaker) {
                            ReleaseRow(release: release, isInCollection: collectionStore.isInCollection(release.sneaker))
                        }
                        .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                            if !collectionStore.isInCollection(release.sneaker) {
                                Button {
                                    collectionStore.add(release.sneaker)
                                } label: {
                                    Label("Add to Closet", systemImage: "plus.circle.fill")
                                }
                                .tint(.orange)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Releases")
            .navigationDestination(for: Sneaker.self) { sneaker in
                SneakerDetailView(sneaker: sneaker, showWhereToBuy: true)
            }
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showAddRelease = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                    }
                }
            }
            .sheet(isPresented: $showAddRelease) {
                AddReleaseView(releasesStore: releasesStore)
            }
        }
    }
}

struct ReleaseRow: View {
    let release: SneakerRelease
    let isInCollection: Bool
    private static let dateFormatter: DateFormatter = {
        let f = DateFormatter()
        f.dateStyle = .medium
        return f
    }()
    
    var body: some View {
        HStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 8)
                .fill(Color.orange.opacity(0.2))
                .frame(width: 56, height: 56)
                .overlay(Image(systemName: "shoeprints.fill").foregroundStyle(.orange))
            
            VStack(alignment: .leading, spacing: 4) {
                Text(release.sneaker.name)
                    .font(.headline)
                    .lineLimit(1)
                Text(release.sneaker.brand)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                if let color = release.sneaker.colorway {
                    Text(color)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 2) {
                Text(Self.dateFormatter.string(from: release.releaseDate))
                    .font(.caption)
                    .foregroundStyle(release.isUpcoming ? .orange : .secondary)
                if isInCollection {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(.green)
                        .font(.caption)
                }
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    ReleasesView()
        .environmentObject(CollectionStore())
        .environmentObject(ReleasesStore())
}
