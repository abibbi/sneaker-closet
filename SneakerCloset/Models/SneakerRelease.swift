//
//  SneakerRelease.swift
//  Sneaker Closet
//

import Foundation

struct SneakerRelease: Identifiable {
    let id: UUID
    var sneaker: Sneaker
    var releaseDate: Date
    var isUpcoming: Bool { releaseDate > Date() }
    
    init(id: UUID = UUID(), sneaker: Sneaker, releaseDate: Date) {
        self.id = id
        self.sneaker = sneaker
        self.releaseDate = releaseDate
    }
}
