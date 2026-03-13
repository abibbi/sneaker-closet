//
//  ReleasesStore.swift
//  Sneaker Closet
//

import Foundation
import SwiftUI

@MainActor
class ReleasesStore: ObservableObject {
    @Published var releases: [SneakerRelease] = []
    
    init() {
        loadSampleReleases()
    }
    
    var upcomingReleases: [SneakerRelease] {
        releases.filter { $0.isUpcoming }.sorted { $0.releaseDate < $1.releaseDate }
    }
    
    var pastReleases: [SneakerRelease] {
        releases.filter { !$0.isUpcoming }.sorted { $0.releaseDate > $1.releaseDate }
    }
    
    func addRelease(sneaker: Sneaker, date: Date) {
        let release = SneakerRelease(sneaker: sneaker, releaseDate: date)
        if !releases.contains(where: { $0.sneaker.id == sneaker.id && Calendar.current.isDate($0.releaseDate, inSameDayAs: date) }) {
            releases.append(release)
            releases.sort { $0.releaseDate > $1.releaseDate }
        }
    }
    
    private func loadSampleReleases() {
        let calendar = Calendar.current
        let now = Date()
        releases = [
            SneakerRelease(sneaker: Sneaker(name: "Air Jordan 1 Retro High OG", brand: "Nike", colorway: "Black/White", releaseDate: calendar.date(byAdding: .day, value: 7, to: now), retailPrice: 180), releaseDate: calendar.date(byAdding: .day, value: 7, to: now)!),
            SneakerRelease(sneaker: Sneaker(name: "Dunk Low Retro", brand: "Nike", colorway: "Panda", releaseDate: calendar.date(byAdding: .day, value: 14, to: now), retailPrice: 100), releaseDate: calendar.date(byAdding: .day, value: 14, to: now)!),
            SneakerRelease(sneaker: Sneaker(name: "Yeezy Boost 350 V2", brand: "Adidas", colorway: "Zebra", releaseDate: calendar.date(byAdding: .day, value: -5, to: now), retailPrice: 220), releaseDate: calendar.date(byAdding: .day, value: -5, to: now)!),
            SneakerRelease(sneaker: Sneaker(name: "New Balance 550", brand: "New Balance", colorway: "White/Green", releaseDate: calendar.date(byAdding: .day, value: 21, to: now), retailPrice: 130), releaseDate: calendar.date(byAdding: .day, value: 21, to: now)!),
            SneakerRelease(sneaker: Sneaker(name: "Air Max 1", brand: "Nike", colorway: "Anniversary Red", releaseDate: calendar.date(byAdding: .day, value: -30, to: now), retailPrice: 150), releaseDate: calendar.date(byAdding: .day, value: -30, to: now)!)
        ]
        releases.sort { $0.releaseDate > $1.releaseDate }
    }
}
