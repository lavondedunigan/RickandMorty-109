//
//  CharacterListView.swift
//  RickAndMorty
//
//  Created by Lavonde Dunigan on 10/23/25.
//
import SwiftUI

struct CharacterListView: View {
    @StateObject private var vm = CharactersVM()
    
    var body: some View {
        NavigationStack {
            Group {
                switch vm.state {
                case .idle:
                    Color.clear
                        .onAppear {
                            Task { await vm.firstLoad() }
                        }
                case .loading:
                    ProgressView("Loading characters...")
                case .loaded:
//                    charactersList
                    Text("Loaded")
                case .failed(let error):
//                    errorView(error)
                    Text("Error")
                }
            }
            .navigationTitle("Rick & Morty")
            .searchable(text: $vm.searchText, prompt: "Search characters")
            .onChange(of: vm.searchText) { oldValue, newValue in
                Task { await vm.applySearch() }
            }
        }
    }
    private var characteerList: some View {
        VStack(spacing: 10) {
            List(vm.characters) { character in
                NavigationLink(value: character) {
                    Text("CharacterRow")
//                    CharacterRow(character: character)
                }
            }
            .navigationDestination(for: RMCharacter.self) {
                character in
//                CharacterDetailView(character: character)
                CharacterDetailView()
                }
            }
          
            
        }
    }

#Preview {
    CharacterListView()
}
