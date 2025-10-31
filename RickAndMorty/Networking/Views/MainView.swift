////
////  MainView.swift
////  RickAndMorty
////
////  Created by Lavonde Dunigan on 10/25/25.
////
//
//import SwiftUI
//
//enum ResourceType: String, CaseIterable, Identifiable {
//    case characters = "Characters"
//    case episondes = "Episodes"
//    case locations = "Locations"
//    
//    var id: String { rawValue }
//}
//struct MainView: View {
//    @State private var selectedTab: ResourceType = .characters
//    
//    var body: some View {
//        NavigationStack {
//            VStack {
//                Picker("Select Resuource", selection: $selectedTab)
//                    {
//                    ForEach(ResourceType.allCases) { resource in
//                        Text)resource.rawValue}.tag(resource)
//                }
//            }
//            PickerStyle(.segmented)
//                .padding()
//            
//            Group {
//                switch selectedTab {
//                case .characters:
//                    CharactersListView()
//                case .episodes:
//                    EpisodeListView()
//                case .location()
//                    LocationListview()
//                }
//            }
//            .animation(.easeInOut, value: selectedTab)
//            .transition(.opacity)
//        }
//        .navigationTitle("Rick $ Morty API")
//    }
//}
