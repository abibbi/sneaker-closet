//
//  CollectionView.swift
//  Sneaker Closet
//

import SwiftUI

struct CollectionView: View {
    @EnvironmentObject var collectionStore: CollectionStore
    
    var body: some View {
        NavigationStack {
            Group {
                if collectionStore.sneakers.isEmpty {
                    ContentUnavailableView {
                        Label("Your Closet is Empty", systemImage: "shoeprints.fill")
                    } description: {
                        Text("Add sneakers from Releases or add your own. Your collection will show here with options to buy.")
                    } actions: {
                        Text("Go to Releases tab to add sneakers")
                            .font(.caption)
                    }
                } else {
                    List {
                        ForEach(collectionStore.sneakers) { sneaker in
                            NavigationLink(value: sneaker) {
                                CollectionRow(sneaker: sneaker)
                            }
                            .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                                Button(role: .destructive) {
                                    collectionStore.remove(sneaker)
                                } label: {
                                    Label("Remove", systemImage: "trash")
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("My Closet")
            .navigationDestination(for: Sneaker.self) { sneaker in
                SneakerDetailView(sneaker: sneaker, showWhereToBuy: true)
            }
        }
    }
}

struct CollectionRow: View {
    let sneaker: Sneaker
    
    var body: some View {
        HStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 8)
                .fill(Color.orange.opacity(0.2))
                .frame(width: 56, height: 56)
                .overlay(Image(systemName: "shoeprints.fill").foregroundStyle(.orange))
            
            VStack(alignment: .leading, spacing: 4) {
                Text(sneaker.name)
                    .font(.headline)
                    .lineLimit(1)
                Text(sneaker.brand)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                if let price = sneaker.retailPrice {
                    Text("$\(Int(price))")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            
            Spacer()
            
            Image(systemName: "bag.fill")
                .foregroundStyle(.orange)
                .font(.caption)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    CollectionView()
        .environmentObject(CollectionStore())
}
