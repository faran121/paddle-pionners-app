//
//  EquipmentDetailView.swift
//  PaddlePioneers
//
//  Created by Work on 14/05/2024.
//

import SwiftUI

struct EquipmentDetailView: View {
    let equipment: WatercraftEquipment

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 10) {
                Text("\(equipment.equipmentType): \(equipment.brand) \(equipment.model) (\(equipment.year))")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundStyle(Color.green.gradient)

                Group {
                    DetailRow(label: "Length (ft):", value: equipment.length)
                    DetailRow(label: "Capacity:", value: equipment.capacity)
                    DetailRow(label: "Suitable For:", value: equipment.suitableFor)
                    DetailRow(label: "Location:", value: equipment.location)
                    DetailRow(label: "Condition:", value: equipment.condition)
                }

                if equipment.rentOrPurchase == "Rent" {
                    Group {
                        if let rentalPrice = equipment.rentalPricePerDay {
                            DetailRow(label: "Rental Price Per Day ($):", value: String(format: "%.2f", rentalPrice))
                        }
                        if let startDate = equipment.rentalStartDate, let endDate = equipment.rentalEndDate {
                            DetailRow(label: "Rental Start Date:", value: startDate, formatter: itemFormatter)
                            DetailRow(label: "Rental End Date:", value: endDate, formatter: itemFormatter)
                        }
                    }
                } else if let purchasePrice = equipment.purchasePrice {
                    DetailRow(label: "Purchase Price ($):", value: String(format: "%.2f", purchasePrice))
                }

                DetailRow(label: "Contact Name:", value: equipment.contactName)
                DetailRow(label: "Contact Phone:", value: equipment.contactPhone)

                if !equipment.notes.isEmpty {
                    VStack(alignment: .leading) {
                        Text("Notes:")
                            .fontWeight(.semibold)
                        Text(equipment.notes)
                            .padding(.top, 5)
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Equipment Details")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var itemFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        return formatter
    }
}

struct EquipmentRowView: View {
    var equipment: WatercraftEquipment

    var body: some View {
        VStack(alignment: .leading) {
            Text("\(equipment.equipmentType): \(equipment.brand) \(equipment.model) (\(equipment.year))")
                .font(.headline)
            Text("Length: \(equipment.length) ft - Capacity: \(equipment.capacity) people")
                .font(.subheadline)
            if equipment.rentOrPurchase == "Rent" {
                Text("Rental: \(equipment.rentalStartDate!, formatter: itemFormatter) to \(equipment.rentalEndDate!, formatter: itemFormatter)")
                    .font(.caption)
            } else {
                Text("For Purchase")
                    .font(.caption)
            }
        }
    }

    private var itemFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        return formatter
    }
}

struct DetailRow: View {
    var label: String
    var value: String
    var formatter: DateFormatter?

    init(label: String, value: String) {
        self.label = label
        self.value = value
        self.formatter = nil
    }

    init(label: String, value: Date, formatter: DateFormatter) {
        self.label = label
        self.value = formatter.string(from: value)
        self.formatter = formatter
    }

    var body: some View {
        HStack {
            Text(label)
                .fontWeight(.semibold)
                .frame(minWidth: 100, alignment: .leading)
            Spacer()
            Text(value)
                .lineLimit(3)
        }
    }
}
