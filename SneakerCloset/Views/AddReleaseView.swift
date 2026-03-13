//
//  AddReleaseView.swift
//  Sneaker Closet
//

import SwiftUI

struct AddReleaseView: View {
    @ObservedObject var releasesStore: ReleasesStore
    @Environment(\.dismiss) private var dismiss
    
    @State private var name = ""
    @State private var brand = "Nike"
    @State private var colorway = ""
    @State private var releaseDate = Date()
    @State private var retailPrice = ""
    
    private let brands = ["Nike", "Adidas", "New Balance", "Jordan", "Puma", "Reebok", "Converse", "Other"]
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Sneaker") {
                    TextField("Name", text: $name)
                    Picker("Brand", selection: $brand) {
                        ForEach(brands, id: \.self) { Text($0) }
                    }
                    TextField("Colorway (optional)", text: $colorway)
                    TextField("Retail price (optional)", text: $retailPrice)
                        .keyboardType(.decimalPad)
                }
                Section("Release date") {
                    DatePicker("Date", selection: $releaseDate, displayedComponents: .date)
                }
            }
            .navigationTitle("Add Release")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        addRelease()
                    }
                    .disabled(name.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
    }
    
    private func addRelease() {
        let price = Double(retailPrice.trimmingCharacters(in: .whitespaces))
        let sneaker = Sneaker(
            name: name.trimmingCharacters(in: .whitespaces),
            brand: brand,
            colorway: colorway.isEmpty ? nil : colorway,
            releaseDate: releaseDate,
            retailPrice: price
        )
        releasesStore.addRelease(sneaker: sneaker, date: releaseDate)
        dismiss()
    }
}

#Preview {
    AddReleaseView(releasesStore: ReleasesStore())
}
