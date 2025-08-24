//
//  ContentView.swift
//  Grocery List
//
//  Created by Swati Gupta on 15/03/25.
//

import SwiftUI
import SwiftData
import TipKit

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext //provides a connection between the view and the model container allowing us to fetch, insert and delete items in the container
    @Query private var items: [Item]
    
    @State private var newItemTitle: String = ""
    
    @FocusState private var isFocused: Bool
    
    let buttonTip = ButtonTip()
    
    func setUpTips() {
        do {
            try Tips.resetDatastore() //resets tips datasource to the initial state for retesting
            Tips.showAllTipsForTesting() //for testing all the tips are displayed
            try Tips.configure([
                .displayFrequency(.immediate)
            ])
        }catch{
            print("Error initialising tipkit: \(error.localizedDescription)")
        }
    }
    
    init () {
        setUpTips()
    }
    
    func addEssentialFoods() {
        modelContext.insert(Item(title: "Cereals and Pasta", isCompleted: true))
        modelContext.insert(Item(title: "Eggs and cheese", isCompleted: false))
        modelContext.insert(Item(title: "Milk and breads", isCompleted:.random()))
        modelContext.insert(Item(title: "Cold drinks", isCompleted:.random()))
    }
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(items) { item in
                    Text(item.title)
                        .font(.title.weight(.light))
                        .padding(.vertical, 2)
                        .foregroundColor(item.isCompleted == false ? Color.primary : Color.accentColor )
                        .strikethrough(item.isCompleted)
                        .italic(item.isCompleted)
                        .swipeActions {
                            Button(role: .destructive) {
                                withAnimation {
                                    modelContext.delete(item)
                                }
                            }label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                        .swipeActions(edge: .leading) {
                            Button("Done", systemImage: item.isCompleted ? "x.circle" : "checkmark.circle") {
                                item.isCompleted.toggle()
                            }
                            .tint(item.isCompleted ? .accentColor : Color.green)
                        }
                }
            }
            .navigationTitle("Grocery List")
            .toolbar {
                if items.isEmpty {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            addEssentialFoods()
                        }label: {
                            Image(systemName: "carrot")
                        }
                        .popoverTip(buttonTip)
                    }
                }
            }
            .overlay {
                if items.isEmpty {
                    ContentUnavailableView("Empty Cart", systemImage: "cart.circle", description: Text("Add some items to the grocery list"))
                }
            }
            .safeAreaInset(edge: .bottom, content: {
                VStack(spacing:12) {
                    TextField("", text: $newItemTitle)
                        .textFieldStyle(.plain)
                        .padding(12)
                        .background(.tertiary)
                        .cornerRadius(12)
                        .font(.title.weight(.light))
                        .focused($isFocused)
                    Button {
                        guard !newItemTitle.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
                        let item = Item(title: newItemTitle, isCompleted: false)
                        modelContext.insert(item)
                        newItemTitle = ""
                        isFocused = false
                    }label: {
                        Text("Save")
                            .font(.title2.weight(.medium))
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .buttonBorderShape(.roundedRectangle)
                    .controlSize(.extraLarge)
                }
                .padding()
                .background(.bar)
            })
        }
    }
}

#Preview("Sample data"){
    let items = [
        Item(title: "Cereals and Pasta", isCompleted: false),
        Item(title: "Eggs and cheese", isCompleted: true),
        Item(title: "Milk and breads", isCompleted: .random()),
        Item(title: "Cold drinks", isCompleted: .random())
    ]
    
    let container = try! ModelContainer(for:Item.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
    
    for item in items {
        container.mainContext.insert(item)
    }
    
    return ContentView()
        .modelContainer(container)
}

#Preview("Empty List") {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
