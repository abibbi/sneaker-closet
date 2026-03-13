//
//  SneakerDetailView.swift
//  Sneaker Closet
//

import SwiftUI

struct SneakerDetailView: View {
    let sneaker: Sneaker
    let showWhereToBuy: Bool
    @EnvironmentObject var collectionStore: CollectionStore
    @Environment(\.openURL) private var openURL
    
    private static let dateFormatter: DateFormatter = {
        let f = DateFormatter()
        f.dateStyle = .long
        return f
    }()
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Hero area
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.orange.opacity(0.15))
                    .frame(height: 200)
                    .overlay(Image(systemName: "shoeprints.fill").font(.system(size: 60)).foregroundStyle(.orange))
                    .padding(.horizontal)
                
                VStack(alignment: .leading, spacing: 12) {
                    Text(sneaker.name)
                        .font(.title2.bold())
                    Text(sneaker.brand)
                        .font(.title3)
                        .foregroundStyle(.secondary)
                    if let color = sneaker.colorway {
                        Label(color, systemImage: "paintpalette.fill")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    if let date = sneaker.releaseDate {
                        Label(Self.dateFormatter.string(from: date), systemImage: "calendar")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    if let price = sneaker.retailPrice {
                        Label("$\(Int(price)) retail", systemImage: "tag.fill")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding(.horizontal)
                
                if showWhereToBuy {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Where to buy")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        VStack(spacing: 0) {
                            ForEach(sneaker.buyOptions()) { option in
                                Button {
                                    if let url = URL(string: option.url) {
                                        openURL(url)
                                    }
                                } label: {
                                    HStack {
                                        Image(systemName: option.iconName)
                                            .foregroundStyle(.orange)
                                            .frame(width: 28, alignment: .center)
                                        Text(option.name)
                                            .foregroundStyle(.primary)
                                        Spacer()
                                        Image(systemName: "arrow.up.right")
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }
                                    .padding()
                                }
                                .buttonStyle(.plain)
                                
                                if option.id != sneaker.buyOptions().last?.id {
                                    Divider()
                                        .padding(.leading, 44)
                                }
                            }
                        }
                        .background(Color(.secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .padding(.horizontal)
                    }
                }
                
                // Add/Remove from closet
                if collectionStore.isInCollection(sneaker) {
                    Button {
                        collectionStore.remove(sneaker)
                    } label: {
                        Label("Remove from Closet", systemImage: "minus.circle.fill")
                            .frame(maxWidth: .infinity)
                            .padding()
                    }
                    .buttonStyle(.bordered)
                    .tint(.red)
                    .padding(.horizontal)
                } else {
                    Button {
                        collectionStore.add(sneaker)
                    } label: {
                        Label("Add to Closet", systemImage: "plus.circle.fill")
                            .frame(maxWidth: .infinity)
                            .padding()
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.orange)
                    .padding(.horizontal)
                }
            }
            .padding(.vertical, 20)
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        SneakerDetailView(sneaker: Sneaker(name: "Air Jordan 1", brand: "Nike", colorway: "Black/White", retailPrice: 180), showWhereToBuy: true)
            .environmentObject(CollectionStore())
    }
}
