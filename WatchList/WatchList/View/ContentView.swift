//
//  ContentView.swift
//  WatchList
//
//  Created by Swati Gupta on 25/03/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    //MARK: - Properties
    @Environment(\.modelContext) var modelContext
    @Query private var movies: [Movie]
    @State private var isSheetPresented: Bool = false
    @State private var randomMovieTitle: String = ""
    @State private var isshowAlert: Bool = false
    
    //MARK: Functions
    private func getRandomMovieTitle() {
        if !movies.isEmpty {
            let randomIndex = Int.random(in: 0..<movies.count)
            randomMovieTitle = movies[randomIndex].title
        }
    }
    
    var body: some View {
        List {
            if !movies.isEmpty {
                Section(header: VStack {
                    Text("WatchList")
                        .font(.largeTitle.weight(.black))
                        .foregroundStyle(.blue.gradient)
                        .padding()
                    
                    HStack {
                        Label("Title", systemImage:"movieclapper")
                        Spacer()
                        Label("Genre", systemImage: "tag")
                    }
                }) {
                    ForEach(movies) { movie in
                        HStack {
                            Text(movie.title)
                                .font(.title.weight(.light))
                                .padding(.vertical, 2)
                            
                            Spacer()
                            
                            Text(movie.genre.name)
                                .font(.footnote.weight(.medium))
                                .padding(.vertical, 3)
                                .padding(.horizontal, 6)
                                .background(
                                    Capsule()
                                        .stroke(lineWidth: 1)
                                )
                                .foregroundStyle(.tertiary)
                        }
                        .swipeActions {
                            Button(role: .destructive) {
                                modelContext.delete(movie)
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                    }
                }
            }
        }
        .overlay {
            if movies.isEmpty {
                EmptyListView()
            }
        }
        //MARK: Safe area
        .safeAreaInset(edge: .bottom, alignment: .center) {
            //New movie button
            HStack {
                if movies.count >= 2 {
                    Button {
                        getRandomMovieTitle()
                        isshowAlert = true
                    } label: {
                        ButtonImageView(symbolName: "arrow.trianglehead.2.clockwise.rotate.90.circle.fill")
                    }
                    .alert(randomMovieTitle, isPresented: $isshowAlert) {
                        Button("OK", role: .cancel){}
                    }
                    .accessibilityLabel("Random Movie")
                    .sensoryFeedback(.success, trigger: isshowAlert)
                }
                Spacer()
                Button {
                    isSheetPresented.toggle()
                } label: {
                    ButtonImageView(symbolName: "plus.circle.fill")
                }
                .accessibilityLabel("New Movie")
                .sensoryFeedback(.success, trigger: isshowAlert)
            }
            .padding(.horizontal)
        } // safe area
        //MARK: Sheet
        .sheet(isPresented: $isSheetPresented) {
            NewMovieFormView()
        }
    }
}

#Preview("Sample Data") {
    ContentView()
        .modelContainer(Movie.preview)
}

#Preview("Empty List") {
    ContentView()
        .modelContainer(for:Movie.self, inMemory: true)
}
