//
//  AddContactView.swift
//  ContactManagement
//
//  Created by Sk Sahabuddin on 24/12/26.
//


import SwiftUI
import SwiftData
import PhotosUI

/*
 Saving images
 
 Create 2 variables: one for the photo item we select from the photo library
 and another one for thr image data.
 
 Create PhotosPicker and bind the photo item variable.
 
 Create an onChange block to observe changes in the photo item variable.
 
 Inside the onChange block, convert the photo photo item to data and
 then save data to the image data variable.
 
 Save the image data to filemanager
 */


struct AddContactView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    
    @State private var selectedImageData: Data?
    @State private var selectedPhotoFromThePhotoLibrary: PhotosPickerItem?
    
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var phone = ""
    @State private var email = ""
    
    
    var body: some View {
        NavigationStack{
            Form {
                Group {
                    if let selectedImageData {
                        Image(uiImage: UIImage(data: selectedImageData) ?? UIImage())
                            .resizable()
                            .frame(width: 150, height: 150)
                            .clipShape(Circle())
                    }
                    
                    PhotosPicker("Press to select an image",
                                 selection: self.$selectedPhotoFromThePhotoLibrary,
                                 matching: .images,
                                 preferredItemEncoding: .current)
                }
                
                Section("Name"){
                    TextField("First Name" , text: $firstName)
                    TextField("Last Name" , text: $lastName)
                }
                
                
                Section("Phone Number"){
                   TextField("Phone Number" , text: $phone)
                        .keyboardType(.phonePad)
                }
                
                Section("Email") {
                    TextField("Email", text: $email)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                }
                
                
            }
            .navigationTitle("New Contact")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar{
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel"){
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction){
                    Button("Done"){
                        saveContact()
                    }
                    .disabled(firstName.isEmpty)
                }
            }
        }
        .onAppear {
            self.createUserImageDirectory()
        }
        .onChange(of: self.selectedPhotoFromThePhotoLibrary) { _, selectedPhoto in
            if let selectedPhoto {
                Task {
                    do {
                        if let imageData = try await selectedPhoto.loadTransferable(type: Data.self) {
                            self.selectedImageData = imageData
                            self.selectedPhotoFromThePhotoLibrary = nil
                        }
                    } catch {
                        print("Load transfer failed")
                    }
                }
            }
        }
    }
    
    private func saveContact() {
        if let imageDirectory = self.saveImage("\(self.email.replacingOccurrences(of: "@", with: "_"))") {
            print(imageDirectory)
        }
//        let contact = ContactModel(firstName: firstName, lastName: lastName)
//        
//        let newPhone = PhoneNumberModel(number: phone)
//        contact.phoneNumber.append(newPhone)
//        
//        let newEmail = EmailModel(email: email)
//        contact.email.append(newEmail)
//        
//        
//        context.insert(contact)
//        
//        dismiss()
    }
    
    
    
    private func createUserImageDirectory() {
        do {
            let documentsDirectory = try fileManager.url(for: .documentDirectory,
                                                         in: .userDomainMask,
                                                         appropriateFor: nil,
                                                         create: false)
            
            let userImagePath = documentsDirectory.appending(component: userImageFolderName).path(percentEncoded: false)
            
            if !fileManager.fileExists(atPath: userImagePath) {
                try fileManager.createDirectory(atPath: userImagePath, withIntermediateDirectories: false)
            }
        } catch {
            print("No document directory found")
        }
    }
    
    
    
    private func saveImage(_ imageName: String) -> String? {
        if let userImageDirectory,
           let selectedImageData {
            let imagePath = userImageDirectory.appending(path: "\(imageName).jpg").path(percentEncoded: false)
            
            fileManager.createFile(atPath: imagePath, contents: selectedImageData)
            
            return imagePath
        } else {
            return nil
        }
    }
}

