//
//  ContentView.swift
//  PaddlePioneers
//
//  Created by Work on 14/05/2024.
//

import SwiftUI

struct ContentView: View {
    @StateObject var viewModel = WatercraftViewModel()

    var body: some View {
        TabView {
            EquipmentListView(viewModel: viewModel)
                .tabItem {
                    Image(systemName: "list.dash")
                    Text("Equipment")
                }
            DashboardView(viewModel: viewModel)
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Dashboard")
                }
            SearchView(viewModel: viewModel)
                .tabItem {
                    Image(systemName: "magnifyingglass")
                    Text("Search")
                }
        }
    }
}

struct SearchView: View {
    @ObservedObject var viewModel: WatercraftViewModel
    @State private var searchText = ""

    var body: some View {
        NavigationView {
            VStack {
                SearchBar(text: $searchText)
                List {
                    ForEach(viewModel.equipmentList.filter {
                        searchText.isEmpty ? true : $0.model.contains(searchText)
                    }) { equipment in
                        EquipmentRowView(equipment: equipment)
                    }
                }
                .navigationTitle("Search Equipment")
            }
        }
    }
}

struct SearchBar: UIViewRepresentable {
    @Binding var text: String

    class Coordinator: NSObject, UISearchBarDelegate {
        @Binding var text: String

        init(text: Binding<String>) {
            _text = text
        }

        func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
            text = searchText
        }
    }

    func makeCoordinator() -> Coordinator {
        return Coordinator(text: $text)
    }

    func makeUIView(context: UIViewRepresentableContext<SearchBar>) -> UISearchBar {
        let searchBar = UISearchBar(frame: .zero)
        searchBar.delegate = context.coordinator
        return searchBar
    }

    func updateUIView(_ uiView: UISearchBar, context: UIViewRepresentableContext<SearchBar>) {
        uiView.text = text
    }
}


#Preview {
    ContentView()
}
