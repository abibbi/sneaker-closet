//
//  Sneaker.swift
//  Sneaker Closet
//

import Foundation

struct Sneaker: Identifiable, Codable, Hashable {
    var id: UUID
    var name: String
    var brand: String
    var styleCode: String?
    var colorway: String?
    var releaseDate: Date?
    var imageURL: String?
    var retailPrice: Double?
    var notes: String?
    
    init(
        id: UUID = UUID(),
        name: String,
        brand: String,
        styleCode: String? = nil,
        colorway: String? = nil,
        releaseDate: Date? = nil,
        imageURL: String? = nil,
        retailPrice: Double? = nil,
        notes: String? = nil
    ) {
        self.id = id
        self.name = name
        self.brand = brand
        self.styleCode = styleCode
        self.colorway = colorway
        self.releaseDate = releaseDate
        self.imageURL = imageURL
        self.retailPrice = retailPrice
        self.notes = notes
    }
}

// MARK: - Where to buy
struct BuyOption: Identifiable {
    let id = UUID()
    let name: String
    let url: String
    let iconName: String
}

extension Sneaker {
    /// Default retailers for finding this sneaker (user can open in browser).
    func buyOptions() -> [BuyOption] {
        let query = (name + " " + brand).addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        return [
            BuyOption(name: "Nike", url: "https://www.nike.com/w?q=\(query)", iconName: "checkmark.circle.fill"),
            BuyOption(name: "StockX", url: "https://stockx.com/search?s=\(query)", iconName: "chart.line.uptrend.xyaxis"),
            BuyOption(name: "GOAT", url: "https://www.goat.com/search?query=\(query)", iconName: "bag.fill"),
            BuyOption(name: "eBay", url: "https://www.ebay.com/sch/i.html?_nkw=\(query)", iconName: "cart.fill"),
            BuyOption(name: "Google Shopping", url: "https://www.google.com/search?tbm=shop&q=\(query)", iconName: "magnifyingglass")
        ]
    }
}
