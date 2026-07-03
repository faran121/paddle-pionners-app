//
//  EquipmentCreationView.swift
//  PaddlePioneers
//
//  Created by Work on 14/05/2024.
//

import SwiftUI

struct EquipmentCreationView: View {
    @Environment(\.presentationMode) var presentationMode
    @StateObject var viewModel: WatercraftViewModel
    @State private var equipmentType = "Canoe"
    @State private var brand = ""
    @State private var model = ""
    @State private var length = ""
    @State private var year = ""
    @State private var condition = "New"
    @State private var rentOrPurchase = "Rent"
    @State private var rentalPricePerDay = ""
    @State private var purchasePrice = ""
    @State private var rentalStartDate = Date()
    @State private var rentalEndDate = Date()
    @State private var capacity = ""
    @State private var suitableFor = "Rivers"
    @State private var location = ""
    @State private var contactName = ""
    @State private var contactPhone = ""
    @State private var notes = ""

    var body: some View {
        Form {
            Picker("Equipment Type", selection: $equipmentType) {
                ForEach(viewModel.equipmentTypes, id: \.self) { Text($0) }
            }
            TextField("Brand", text: $brand)
            TextField("Model", text: $model)
            TextField("Length (ft)", text: $length)
                .keyboardType(.decimalPad)
            TextField("Year", text: $year)
                .keyboardType(.numberPad)
            Picker("Condition", selection: $condition) {
                ForEach(viewModel.conditionOptions, id: \.self) { Text($0) }
            }
            Picker("Rent or Purchase", selection: $rentOrPurchase) {
                ForEach(viewModel.rentOrPurchaseOptions, id: \.self) { Text($0) }
            }
            if rentOrPurchase == "Rent" {
                TextField("Rental Price Per Day ($)", text: $rentalPricePerDay)
                    .keyboardType(.decimalPad)
                DatePicker("Rental Start Date", selection: $rentalStartDate, displayedComponents: .date)
                DatePicker("Rental End Date", selection: $rentalEndDate, displayedComponents: .date)
            } else {
                TextField("Purchase Price ($)", text: $purchasePrice)
                    .keyboardType(.decimalPad)
            }
            TextField("Capacity (people)", text: $capacity)
                .keyboardType(.numberPad)
            Picker("Suitable For", selection: $suitableFor) {
                ForEach(viewModel.suitableForOptions, id: \.self) { Text($0) }
            }
            TextField("Location", text: $location)
            TextField("Contact Name", text: $contactName)
            TextField("Contact Phone", text: $contactPhone)
                .keyboardType(.phonePad)
            PlaceholderTextEditor(placeholder: "Enter additional notes here...", text: $notes)

            Button("Save") {
                let newEquipment = WatercraftEquipment(
                    equipmentType: equipmentType,
                    brand: brand,
                    model: model,
                    length: length,
                    year: year,
                    condition: condition,
                    rentalPricePerDay: rentOrPurchase == "Rent" ? Double(rentalPricePerDay) : nil,
                    purchasePrice: rentOrPurchase == "Purchase" ? Double(purchasePrice) : nil,
                    rentalStartDate: rentOrPurchase == "Rent" ? rentalStartDate : nil,
                    rentalEndDate: rentOrPurchase == "Rent" ? rentalEndDate : nil,
                    capacity: capacity,
                    suitableFor: suitableFor,
                    location: location,
                    rentOrPurchase: rentOrPurchase,
                    contactName: contactName,
                    contactPhone: contactPhone,
                    notes: notes
                )
                viewModel.addEquipment(equipment: newEquipment)
                presentationMode.wrappedValue.dismiss()
            }
        }
        .navigationBarTitle("Add New Equipment", displayMode: .inline)
    }
}

struct PlaceholderTextEditor: View {
    var placeholder: String
    @Binding var text: String
    var minHeight: CGFloat = 100
    var maxHeight: CGFloat = 200

    var body: some View {
        ZStack(alignment: .topLeading) {
            if text.isEmpty {
                Text(placeholder)
                    .foregroundColor(Color.gray)
                    .padding(.leading, 4)
                    .padding(.top, 8)
            }
            TextEditor(text: $text)
                .frame(minHeight: minHeight, maxHeight: maxHeight)
                .padding(.leading, -4)
                .padding(.top, -8)
        }
        .padding(4)
    }
}

struct EquipmentListView: View {
    @StateObject var viewModel: WatercraftViewModel
    @State private var showingCreationView = false

    var body: some View {
        NavigationView {
            ZStack(alignment: Alignment(horizontal: .trailing, vertical: .bottom)) {
                VStack {
                    headerView
                    if viewModel.equipmentList.isEmpty {
                        emptyStateView
                    } else {
                        equipmentList
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                addButton
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .sheet(isPresented: $showingCreationView) {
                EquipmentCreationView(viewModel: viewModel)
            }
        }
    }

    private var headerView: some View {
        Text("Canoes & Kayaks")
            .font(.largeTitle)
            .padding()
            .foregroundStyle(Color.green.gradient)
    }

    private var emptyStateView: some View {
        Text("No equipment currently available. Tap the '+' to add new equipment.")
            .padding()
            .multilineTextAlignment(.center)
    }

    private var equipmentList: some View {
        List {
            ForEach(viewModel.equipmentList) { equipment in
                NavigationLink(destination: EquipmentDetailView(equipment: equipment)) {
                    EquipmentRowView(equipment: equipment)
                }
            }
            .onDelete(perform: viewModel.deleteEquipment)
        }
    }
    
    private var addButton: some View {
        Button(action: {
            showingCreationView = true
        }) {
            Image(systemName: "plus")
                .resizable()
                .frame(width: 48, height: 48)
                .padding()
                .foregroundColor(.white)
                .background(Color.green.gradient)
                .clipShape(Circle())
                .shadow(radius: 10)
        }
        .padding(.bottom, 50)
        .padding(.trailing, 20)
    }
}

