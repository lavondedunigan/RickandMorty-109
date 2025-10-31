//
//  ContentView.swift
//  RickandMorty 109
//
//  Created by Lavonde Dunigan on 10/23/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var vm = CharactersVM()
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 20) {
                Text("Rick & Morty")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 40)
                
                ScrollView {
                    ForEach(vm.characters) { character in
                        HStack(spacing: 12) {
                            AsyncImage(url: URL(string: character.image)) { image in
                                image
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                            } placeholder: {
                                ProgressView()
                            }
                            .frame(width: 60, height: 60)
                            .clipShape(Circle())
                            
                            VStack(alignment: .leading, spacing: 4)
                            {
                                Text(character.name)
                                    .foregroundColor(.white)
                                    .font(.headline)
                                
                                Text("\(character.status) \(character.species)")
                                    .foregroundColor(.gray)
                                    .font(.caption)
                            }
                            
                            Spacer()
                        }
                        .padding()
                        
                    }
                }
                Spacer()
            }
            .padding(.horizontal)
        }
        .task {
            await vm.firstLoad()
        }
    }
}
        
#Preview {
    ContentView()
}
    
