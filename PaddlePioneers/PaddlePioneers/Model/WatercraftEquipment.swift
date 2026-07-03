//
//  WatercraftEquipment.swift
//  PaddlePioneers
//
//  Created by Work on 14/05/2024.
//

import Foundation

struct WatercraftEquipment: Identifiable {
    let id = UUID()
    var equipmentType: String
    var brand: String
    var model: String
    var length: String
    var year: String
    var condition: String
    var rentalPricePerDay: Double?
    var purchasePrice: Double?
    var rentalStartDate: Date?
    var rentalEndDate: Date?
    var capacity: String
    var suitableFor: String
    var location: String
    var rentOrPurchase: String
    var contactName: String
    var contactPhone: String
    var notes: String
}
