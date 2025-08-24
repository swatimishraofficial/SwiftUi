//
//  NewMovieFormView.swift
//  WatchList
//
//  Created by Swati Gupta on 25/03/25.
//

import SwiftUI
import SwiftData

struct NewMovieFormView: View {
    
    //MARK: Properties
    @Environment(\.modelContext) var modelContext
    @Environment(\.dismiss) var dismiss
    @State private var title: String = ""
    @State private var genre: Genre = .kids
    
    
    //MARK: Functions
    private func addNewMovie() {
        let newMovie = Movie(title: title, genre: genre)
        modelContext.insert(newMovie)
        title = ""
        genre = .kids
    }
    
    var body: some View {
        Form {
            List {
                //MARK: Header
                Text("What to watch")
                    .font(.largeTitle.weight(.black))
                    .foregroundStyle(.blue.gradient)
                    .frame(minWidth:0, maxWidth: .infinity, alignment: .center)
                    .padding(.vertical)
                
                //MARK: Title
                TextField("Movie Title", text: $title)
                    .font(.largeTitle.weight(.light))
                    .textFieldStyle(.roundedBorder)
                
                //MARK: Genre
                Picker("Genre", selection: $genre) {
                    ForEach(Genre.allCases) { genre in
                        Text(genre.name)
                            .tag(genre)
                    }
                }
                
                //MARK: Save Button
                Button {
                    if title.isEmpty || title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty { return }
                    else {
                        addNewMovie()
                        dismiss()
                    }
                }label: {
                    Text("Save")
                        .font(.title2.weight(.medium))
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.extraLarge)
                .buttonBorderShape(.roundedRectangle)
                
                //MARK: Cancel Button
                Button {
                    dismiss()
                }label: {
                    Text("Close")
                        .frame(maxWidth: .infinity)
                }
                
            }
            .listRowSeparator(.hidden)
        }// Form
    }
}

#Preview {
    NewMovieFormView()
}
