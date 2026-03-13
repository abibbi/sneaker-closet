//
//  CollectionStore.swift
//  Sneaker Closet
//

import Foundation
import SwiftUI

@MainActor
class CollectionStore: ObservableObject {
    @Published var sneakers: [Sneaker] = []
    
    private let saveKey = "SneakerCloset_Collection"
    
    init() {
        load()
    }
    
    func add(_ sneaker: Sneaker) {
        guard !sneakers.contains(where: { $0.id == sneaker.id }) else { return }
        sneakers.append(sneaker)
        save()
    }
    
    func remove(_ sneaker: Sneaker) {
        sneakers.removeAll { $0.id == sneaker.id }
        save()
    }
    
    func isInCollection(_ sneaker: Sneaker) -> Bool {
        sneakers.contains { $0.id == sneaker.id }
    }
    
    private func save() {
        if let encoded = try? JSONEncoder().encode(sneakers) {
            UserDefaults.standard.set(encoded, forKey: saveKey)
        }
    }
    
    private func load() {
        guard let data = UserDefaults.standard.data(forKey: saveKey),
              let decoded = try? JSONDecoder().decode([Sneaker].self, from: data) else { return }
        sneakers = decoded
    }
}
