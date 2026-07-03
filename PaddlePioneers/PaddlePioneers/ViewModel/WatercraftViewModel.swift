//
//  WatercraftViewModel.swift
//  PaddlePioneers
//
//  Created by Work on 14/05/2024.
//

import SwiftUI

class WatercraftViewModel: ObservableObject {
    @Published var equipmentList: [WatercraftEquipment] = []

    let equipmentTypes = ["Canoe", "Kayak"]
    let conditionOptions = ["New", "Like New", "Used - Good", "Used - Fair", "Used - Worn"]
    let suitableForOptions = ["Rivers", "Lakes", "Sea", "Whitewater"]
    let rentOrPurchaseOptions = ["Rent", "Purchase"]

    func addEquipment(equipment: WatercraftEquipment) {
        equipmentList.append(equipment)
    }

    func deleteEquipment(at offsets: IndexSet) {
        equipmentList.remove(atOffsets: offsets)
    }
}

extension WatercraftViewModel {
    func averageRentalPrice() -> Double {
        let rentalPrices = equipmentList.compactMap { $0.rentalPricePerDay }
        guard !rentalPrices.isEmpty else { return 0.0 }
        let total = rentalPrices.reduce(0, +)
        return total / Double(rentalPrices.count)
    }

    func totalRevenue() -> Double {
        let rentalRevenues = equipmentList.compactMap { $0.rentalPricePerDay }
        let purchaseRevenues = equipmentList.compactMap { $0.purchasePrice }
        return rentalRevenues.reduce(0, +) + purchaseRevenues.reduce(0, +)
    }

    func activeRentals() -> [WatercraftEquipment] {
        let currentDate = Date()
        return equipmentList.filter { $0.rentOrPurchase == "Rent" && $0.rentalEndDate ?? Date() >= currentDate }
    }
}
