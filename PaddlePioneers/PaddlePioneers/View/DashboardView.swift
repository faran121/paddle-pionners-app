//
//  DashboardView.swift
//  PaddlePioneers
//
//  Created by Work on 14/05/2024.
//

import SwiftUI

struct DashboardView: View {
    @ObservedObject var viewModel: WatercraftViewModel

    var body: some View {
        VStack {
            Text("Dashboard").font(.largeTitle).padding()
            HStack {
                StatisticCard(title: "Total Equipment", value: "\(viewModel.equipmentList.count)")
                StatisticCard(title: "Average Rental Price", value: String(format: "$%.2f", viewModel.averageRentalPrice()))
            }
            HStack {
                StatisticCard(title: "Total Revenue", value: String(format: "$%.2f", viewModel.totalRevenue()))
                StatisticCard(title: "Rentals Active", value: "\(viewModel.activeRentals().count)")
            }
        }
    }

    struct StatisticCard: View {
        var title: String
        var value: String
        
        var body: some View {
            VStack {
                Text(title).font(.headline).padding()
                Text(value).font(.title).fontWeight(.bold)
            }
            .padding()
            .background(Color.gray.opacity(0.2))
            .cornerRadius(10)
            .shadow(radius: 5)
        }
    }
}
