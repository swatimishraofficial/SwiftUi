//
//  EditPetView.swift
//  Paws
//
//  Created by Swati Gupta on 20/03/25.
//

import SwiftUI
import SwiftData
import PhotosUI

struct EditPetView: View {
    
    @Environment(\.dismiss) private var dismiss
    @Bindable var pet: Pet
    @State private var photoPickerItem: PhotosPickerItem?
    
    var body: some View {
        Form {
            // MARK: - IMAGE
            if let imageData = pet.photo {
                if let img = UIImage(data: imageData) {
                    Image(uiImage: img)
                        .resizable()
                        .scaledToFit()
                        .clipShape(RoundedRectangle(cornerRadius: 8, style: .circular))
                        .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: 300)
                        .padding(.top)
                }
            } else {
                CustomContentUnavailableView(icon: "pawprint.circle", title: "No Photo", description: "Add a photo of your favourite pet to make it easier to find them.")
                    .padding(.top)
            }
            
            // MARK: - PHOTO PICKER
            PhotosPicker(selection: $photoPickerItem, matching: .images) {
                Label("Select a photo", systemImage: "photo.badge.plus")
                    .frame(minWidth:0, maxWidth: .infinity)
            }
            .listRowSeparator(.hidden)
            
            //MARK: - TEXT FIELD
            TextField("Name", text: $pet.name)
                .textFieldStyle(.roundedBorder)
                .font(.title.weight(.light))
                .padding(.vertical)
            //MARK: - BUTTON
            Button {
                dismiss()
            }label: {
                Text("Save")
                    .font(.title3)
                    .fontWeight(.medium)
                    .padding(8)
                    .frame(minWidth:0, maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .listRowSeparator(.hidden)
            .padding(.bottom)
            
        }//: Form
        .listStyle(.plain)
        .navigationTitle("Edit \(pet.name)")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden()
        .onChange(of: photoPickerItem) {
            Task {
                pet.photo = try? await photoPickerItem?.loadTransferable(type: Data.self)
            }
        }
    }
}

#Preview {
    NavigationStack {
        
        do {
            let config = ModelConfiguration(isStoredInMemoryOnly: true)
            let container = try! ModelContainer(for: Pet.self, configurations: config)
            let sampleData = Pet(name:"Daisy")
            
            return EditPetView(pet: sampleData)
                .modelContainer(container)
        } catch {
            fatalError("Could not load preview data: \(error.localizedDescription)")
         }
    }
}
