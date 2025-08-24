//
//  ContentView.swift
//  WishListApp
//
//  Created by Swati Gupta on 14/03/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    
    @Environment(\.modelContext) private var modelContext //model context in swiftui env
    @Query private var wishes: [Wish] //macro to access all the wish data managed by swift data will load all the data from swift data and will automatically manage any update or deletion in the table
    @State private var isAlertShowing: Bool = false
    @State private var title: String = ""
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(wishes) { wish in
                    Text(wish.title)
                        .font(.title.weight(.light))
                        .padding(.vertical, 2)
                        .swipeActions {
                            Button("Delete", role:.destructive) {
                                modelContext.delete(wish)
                            }
                        }
                }
            } //: List
            .navigationTitle("Wishlist")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isAlertShowing.toggle()
                    } label: {
                        Image(systemName: "plus")
                            .imageScale(.large)
                    }
                }
                
                if !wishes.isEmpty {
                    ToolbarItem(placement: .bottomBar) {
                        Text("\(wishes.count) wish\(wishes.count > 1 ? "es" : "")")
                    }
                }
            }
            .alert("Create a new wish", isPresented: $isAlertShowing, actions: {
                TextField("Enter a wish", text: $title)
                Button {
                    modelContext.insert(Wish(title: title))
                    title = ""
                } label: {
                    Text("Save")
                }
            })
            .overlay {
                if wishes.isEmpty {
                    ContentUnavailableView("My WishList", systemImage: "heart.circle", description: Text("No wishes added yet. Add one to get started!"))
                }
            }
        }
    }
}
    
#Preview("Sample List") {
    let container = try! ModelContainer(for: Wish.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
    
    container.mainContext.insert(Wish(title: "Learn SwiftUI and swiftData"))
    container.mainContext.insert(Wish(title: "Loose weight"))
    container.mainContext.insert(Wish(title: "Gym 4 days a week"))
    container.mainContext.insert(Wish(title: "Pilates"))
    container.mainContext.insert(Wish(title: "Data structures and algorithms"))

    
    return ContentView()
        .modelContainer(container)
}

#Preview("Empty List"){
    ContentView()
        .modelContainer(for: Wish.self, inMemory: true) //added otherwise there will be no model context added in the environment
}
